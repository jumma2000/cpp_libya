import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/lesson_model.dart';
import '../../data/seeds/lessons_repository.dart';
import '../../data/services/license_service.dart';
import '../../data/services/local_db.dart';
import '../../data/services/progress_notifier.dart';
import '../lessons/lesson_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<LessonModel> _lessons = LessonsRepository.getAllLessons();
  Map<int, Map<String, dynamic>> _progress = {};
  int? _lastOpenedLessonId;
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
      final lastId = await LocalDb.getLastLessonId();
      final act = await LicenseService.isActivated();
      if (!mounted) return;
      setState(() {
        _progress = data;
        _lastOpenedLessonId = lastId;
        _activated = act;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  LessonModel? get _lastLesson {
    if (_lessons.isEmpty) return null;
    if (_lastOpenedLessonId != null) {
      return _lessons.firstWhere(
        (l) => l.id == _lastOpenedLessonId,
        orElse: () => _lessons.first,
      );
    }
    return _lessons.first;
  }

  String get _averageGrade {
    if (_progress.isEmpty) return '—';
    double sum = 0;
    int count = 0;
    for (final p in _progress.values) {
      final score = (p['score'] as num).toDouble();
      final total = (p['total'] as num).toDouble();
      if (total > 0) {
        sum += (score / total);
        count++;
      }
    }
    if (count == 0) return '—';
    final avg = sum / count;
    if (avg >= 0.85) return 'ممتاز';
    if (avg >= 0.6) return 'جيد جداً';
    return 'يحتاج مراجعة';
  }

  Future<void> _continueLearning() async {
    final lesson = _lastLesson;
    if (lesson == null) return;
    final activated = await LicenseService.isActivated();
    final target = (lesson.id != 1 && !activated) ? _lessons.first : lesson;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: target)),
    );
    _loadProgress();
  }

  @override
  Widget build(BuildContext context) {
    final completed = _progress.length;
    final total = _lessons.length;
    final ratio = total == 0 ? 0.0 : completed / total;
    final last = _lastLesson;

    return Scaffold(
      appBar: AppBar(title: const Text('الرئيسية')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (!_activated)
                  Card(
                    color: const Color(0xFFFFF3E0),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: const [
                          Icon(Icons.lock_outline, color: Color(0xFFE65100)),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'التطبيق غير مفعّل — الدرس الأول مجاني فقط. فعّل التطبيق لفتح كل الدروس.',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5D4037),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (!_activated) const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'مستوى تقدمك',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: ratio,
                            minHeight: 10,
                            backgroundColor: AppTheme.bgLight,
                            color: AppTheme.successGreen,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'أنجزت $completed من أصل $total درس',
                          style: const TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (last != null) ...[
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(14),
                      leading: const CircleAvatar(
                        backgroundColor: AppTheme.navy,
                        foregroundColor: Colors.white,
                        child: Icon(Icons.play_arrow),
                      ),
                      title: const Text(
                        'آخر درس وصلت له',
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          last.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_left),
                      onTap: _continueLearning,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Icons.check_circle_outline,
                        title: 'الدروس المنجزة',
                        value: '$completed / $total',
                        color: AppTheme.successGreen,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.grade_outlined,
                        title: 'متوسط التقدير',
                        value: _averageGrade,
                        color: AppTheme.navy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.navy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _continueLearning,
                    icon: const Icon(Icons.school_outlined),
                    label: const Text('متابعة التعلم'),
                  ),
                ),
              ],
            ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 12.5, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
