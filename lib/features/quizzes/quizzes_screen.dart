import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/lesson_model.dart';
import '../../data/seeds/lessons_repository.dart';
import '../../data/services/license_service.dart';
import '../../data/services/local_db.dart';
import '../../data/services/progress_notifier.dart';
import '../lessons/lesson_detail_screen.dart';

class QuizzesScreen extends StatefulWidget {
  const QuizzesScreen({super.key});

  @override
  State<QuizzesScreen> createState() => _QuizzesScreenState();
}

class _QuizzesScreenState extends State<QuizzesScreen> {
  final List<LessonModel> _lessons = LessonsRepository.getAllLessons();
  Map<int, Map<String, dynamic>> _progress = {};
  bool _loading = true;
  bool _activated = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
    ProgressNotifier.tick.addListener(_loadProgress);
  }

  @override
  void dispose() {
    ProgressNotifier.tick.removeListener(_loadProgress);
    super.dispose();
  }

  Future<void> _loadProgress() async {
    try {
      final data = await LocalDb.getAllProgress();
      final act = await LicenseService.isActivated();
      if (!mounted) return;
      setState(() {
        _progress = data;
        _activated = act;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Color _gradeColor(String grade) {
    if (grade == 'ممتاز') return AppTheme.successGreen;
    if (grade == 'جيد جداً') return Colors.orange;
    return AppTheme.errorRed;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الاختبارات')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildScoreHistoryCard(),
                const SizedBox(height: 16),
                const Text(
                  'بنك الاختبارات السريعة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.navy,
                  ),
                ),
                const SizedBox(height: 10),
                ..._lessons.map(_buildLessonQuizCard),
              ],
            ),
    );
  }

  Widget _buildScoreHistoryCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.history, color: AppTheme.navy),
                SizedBox(width: 8),
                Text(
                  'سجل الدرجات',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_progress.isEmpty)
              const Text(
                'لسه ما سلّمت أي اختبار. اختار درس وابدأ المراجعة!',
                style: TextStyle(color: Colors.black54),
              )
            else
              ..._progress.entries.map(_buildHistoryRow),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryRow(MapEntry<int, Map<String, dynamic>> entry) {
    final lessonId = entry.key;
    final p = entry.value;
    final lesson = _lessons.firstWhere(
      (l) => l.id == lessonId,
      orElse: () => _lessons.first,
    );
    final grade = (p['grade'] as String?) ?? 'يحتاج مراجعة';
    final gradeColor = _gradeColor(grade);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: AppTheme.navy,
            foregroundColor: Colors.white,
            child: Text('$lessonId', style: const TextStyle(fontSize: 12)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              lesson.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${p['score']}/${p['total']}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: gradeColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              grade,
              style: TextStyle(
                color: gradeColor,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonQuizCard(LessonModel lesson) {
    final p = _progress[lesson.id];
    final done = p != null;
    final unlocked = lesson.id == 1 || _activated;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            backgroundColor: unlocked
                ? (done ? AppTheme.successGreen : AppTheme.navy)
                : Colors.grey,
            foregroundColor: Colors.white,
            child: unlocked
                ? Icon(done ? Icons.check : Icons.quiz_outlined, size: 20)
                : const Icon(Icons.lock, size: 18),
          ),
          title: Text(
            lesson.title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            unlocked
                ? '${lesson.stage} • ${lesson.quiz.length} أسئلة'
                : 'مقفل • يحتاج تفعيل',
          ),
          trailing: Icon(
            unlocked ? Icons.chevron_left : Icons.lock,
            color: unlocked ? null : Colors.grey,
          ),
          onTap: () async {
            if (!unlocked) {
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('هذا الاختبار يحتاج تفعيل التطبيق'),
                ),
              );
              return;
            }
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LessonDetailScreen(
                  lesson: lesson,
                  initialTab: 2,
                ),
              ),
            );
            _loadProgress();
          },
        ),
      ),
    );
  }
}
