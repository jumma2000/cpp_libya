import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/lesson_model.dart';
import '../../data/services/local_db.dart';

class LessonDetailScreen extends StatefulWidget {
  final LessonModel lesson;
  final int initialTab;

  const LessonDetailScreen({
    super.key,
    required this.lesson,
    this.initialTab = 0,
  });

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTab,
    );
    LocalDb.saveLastLesson(widget.lesson.id);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title, overflow: TextOverflow.ellipsis),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: AppTheme.accentSand,
          tabs: const [
            Tab(text: 'الشرح'),
            Tab(text: 'الأمثلة'),
            Tab(text: 'الاختبار'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ExplanationTab(lesson: lesson),
          _ExamplesTab(lesson: lesson),
          _QuizTab(lesson: lesson),
        ],
      ),
    );
  }
}

// ================= تبويب الشرح =================
class _ExplanationTab extends StatelessWidget {
  final LessonModel lesson;

  const _ExplanationTab({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              lesson.explanation,
              style: const TextStyle(fontSize: 16, height: 1.7),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3E0),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFFFB74D)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, color: Color(0xFFE65100)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  lesson.examWarning,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF5D4037),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ================= تبويب الأمثلة =================
class _ExamplesTab extends StatelessWidget {
  final LessonModel lesson;

  const _ExamplesTab({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lesson.examples.length,
      itemBuilder: (context, i) {
        final ex = lesson.examples[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: _ExampleCard(example: ex),
        );
      },
    );
  }
}

class _ExampleCard extends StatelessWidget {
  final CodeExample example;

  const _ExampleCard({required this.example});

  Future<void> _copyCode(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: example.code));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ الكود ✅')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    example.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'نسخ الكود',
                  icon: const Icon(Icons.copy, color: AppTheme.navy),
                  onPressed: () => _copyCode(context),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _CodeText(code: example.code),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.bgLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'المخرجات (Output):',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.navy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      example.output,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// تلوين بسيط للكود بدون مكتبات خارجية
class _CodeText extends StatelessWidget {
  final String code;

  const _CodeText({required this.code});

  static const _keywords = <String>{
    'int', 'double', 'char', 'bool', 'string', 'void', 'return',
    'if', 'else', 'for', 'while', 'do', 'switch', 'case', 'break', 'continue',
    'const', 'static', 'using', 'namespace', 'std', 'main',
    'cout', 'cin', 'endl',
    '#include', 'iostream',
    'class', 'public', 'private', 'protected', 'new', 'this', 'virtual',
  };

  @override
  Widget build(BuildContext context) {
    final lines = code.split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines.map((line) {
        return RichText(
          text: TextSpan(
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 13.5,
              color: Color(0xFFE2E8F0),
              height: 1.5,
            ),
            children: _spansForLine(line),
          ),
        );
      }).toList(),
    );
  }

  List<InlineSpan> _spansForLine(String line) {
    final spans = <InlineSpan>[];
    final regex = RegExp(r'\s+|[A-Za-z_#]\w*|\d+|\S');
    for (final m in regex.allMatches(line)) {
      final token = m.group(0)!;
      Color color;
      if (_keywords.contains(token)) {
        color = const Color(0xFF7DD3FC);
      } else if (RegExp(r'^\d+$').hasMatch(token)) {
        color = const Color(0xFFFBBF24);
      } else if (token == '"' || token == "'" || token == '<' || token == '>') {
        color = const Color(0xFFA5B4FC);
      } else {
        color = const Color(0xFFE2E8F0);
      }
      spans.add(TextSpan(text: token, style: TextStyle(color: color)));
    }
    return spans;
  }
}

// ================= تبويب الاختبار (خطوة بخطوة) =================
class _QuizTab extends StatefulWidget {
  final LessonModel lesson;

  const _QuizTab({required this.lesson});

  @override
  State<_QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<_QuizTab> {
  int _currentIndex = 0;
  int _correctCount = 0;
  int _wrongCount = 0;
  bool _answered = false;
  int? _selectedOption;
  bool _finished = false;
  bool _saving = false;

  void _selectOption(int i) {
    if (_answered) return;
    final q = widget.lesson.quiz[_currentIndex];
    setState(() {
      _selectedOption = i;
      _answered = true;
      if (i == q.correctIndex) {
        _correctCount++;
      } else {
        _wrongCount++;
      }
    });
  }

  void _next() {
    if (_currentIndex < widget.lesson.quiz.length - 1) {
      setState(() {
        _currentIndex++;
        _answered = false;
        _selectedOption = null;
      });
    } else {
      setState(() => _finished = true);
      _saveProgress();
    }
  }

  Future<void> _saveProgress() async {
    setState(() => _saving = true);
    final total = widget.lesson.quiz.length;
    final score = _correctCount;
    final ratio = total == 0 ? 0.0 : score / total;
    final grade = ratio >= 0.85
        ? 'ممتاز'
        : ratio >= 0.6
            ? 'جيد جداً'
            : 'يحتاج مراجعة';
    try {
      await LocalDb.saveProgress(
        lessonId: widget.lesson.id,
        score: score,
        total: total,
        grade: grade,
      );
    } catch (_) {}
    if (mounted) setState(() => _saving = false);
  }

  void _reset() {
    setState(() {
      _currentIndex = 0;
      _correctCount = 0;
      _wrongCount = 0;
      _answered = false;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.lesson.quiz;
    if (quiz.isEmpty) {
      return const Center(child: Text('لا توجد أسئلة لهذا الدرس'));
    }
    if (_finished) {
      return _ResultView(
        score: _correctCount,
        total: quiz.length,
        onReset: _reset,
      );
    }

    final q = quiz[_currentIndex];
    final progress = (_currentIndex + 1) / quiz.length;

    return Column(
      children: [
        // شريط التقدم
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'السؤال ${_currentIndex + 1} / ${quiz.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.navy,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.check_circle,
                          color: AppTheme.successGreen, size: 16),
                      const SizedBox(width: 4),
                      Text('$_correctCount',
                          style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.successGreen)),
                      const SizedBox(width: 12),
                      const Icon(Icons.cancel,
                          color: AppTheme.errorRed, size: 16),
                      const SizedBox(width: 4),
                      Text('$_wrongCount',
                          style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.errorRed)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: AppTheme.bgLight,
                  color: AppTheme.navy,
                ),
              ),
            ],
          ),
        ),
        // محتوى السؤال
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    q.question,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ...List.generate(q.options.length, (i) {
                final isSelected = _selectedOption == i;
                final isCorrect = i == q.correctIndex;
                Color borderColor = Colors.black12;
                Color bgColor = AppTheme.bgLight;
                if (_answered) {
                  if (isCorrect) {
                    borderColor = AppTheme.successGreen;
                    bgColor = const Color(0xFFE8F5E9);
                  } else if (isSelected && !isCorrect) {
                    borderColor = AppTheme.errorRed;
                    bgColor = const Color(0xFFFFEBEE);
                  }
                } else if (isSelected) {
                  borderColor = AppTheme.navy;
                  bgColor = AppTheme.accentSand;
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _selectOption(i),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor, width: 1.4),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            size: 18,
                            color: borderColor == Colors.black12
                                ? Colors.black45
                                : borderColor,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              q.options[i],
                              style: const TextStyle(fontSize: 14.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (_answered) ...[
                const SizedBox(height: 6),
                Card(
                  color: _selectedOption == q.correctIndex
                      ? const Color(0xFFE8F5E9)
                      : const Color(0xFFFFEBEE),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _selectedOption == q.correctIndex
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color: _selectedOption == q.correctIndex
                                  ? AppTheme.successGreen
                                  : AppTheme.errorRed,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _selectedOption == q.correctIndex
                                  ? 'إجابة صحيحة!'
                                  : 'إجابة خاطئة',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: _selectedOption == q.correctIndex
                                    ? AppTheme.successGreen
                                    : AppTheme.errorRed,
                              ),
                            ),
                          ],
                        ),
                        if (_selectedOption != q.correctIndex) ...[
                          const SizedBox(height: 6),
                          Text(
                            'الإجابة الصحيحة هي: ${q.options[q.correctIndex]}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.navy,
                            ),
                          ),
                        ],
                        const SizedBox(height: 6),
                        Text(
                          '💡 ${q.explanation}',
                          style: const TextStyle(fontSize: 13.5, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        // زر التالي
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.navy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: _answered ? _next : null,
              child: Text(
                _currentIndex < quiz.length - 1
                    ? 'السؤال التالي'
                    : 'عرض النتيجة',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultView extends StatelessWidget {
  final int score;
  final int total;
  final VoidCallback onReset;

  const _ResultView({
    required this.score,
    required this.total,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : score / total;
    final grade = ratio >= 0.85
        ? 'ممتاز'
        : ratio >= 0.6
            ? 'جيد جداً'
            : 'يحتاج مراجعة';
    final gradeColor = ratio >= 0.85
        ? AppTheme.successGreen
        : ratio >= 0.6
            ? Colors.orange
            : AppTheme.errorRed;
    final wrong = total - score;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(
                  ratio >= 0.6 ? Icons.emoji_events : Icons.sentiment_dissatisfied,
                  size: 64,
                  color: gradeColor,
                ),
                const SizedBox(height: 10),
                Text(
                  'نتيجتك النهائية',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$score / $total',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: gradeColor,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'التقدير: $grade',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: gradeColor,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Stat(
                      label: 'إجابات صحيحة',
                      value: '$score',
                      color: AppTheme.successGreen,
                      icon: Icons.check_circle,
                    ),
                    _Stat(
                      label: 'إجابات خاطئة',
                      value: '$wrong',
                      color: AppTheme.errorRed,
                      icon: Icons.cancel,
                    ),
                    _Stat(
                      label: 'المجموع',
                      value: '$total',
                      color: AppTheme.navy,
                      icon: Icons.quiz,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onReset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _Stat({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 26),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.black54),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
