import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/lesson_model.dart';
import '../../data/seeds/lessons_repository.dart';
import '../../data/services/license_service.dart';
import '../../data/services/local_db.dart';
import '../../data/services/progress_notifier.dart';
import 'lesson_detail_screen.dart';

class LessonsListScreen extends StatefulWidget {
  const LessonsListScreen({super.key});

  @override
  State<LessonsListScreen> createState() => _LessonsListScreenState();
}

class _LessonsListScreenState extends State<LessonsListScreen>
    with SingleTickerProviderStateMixin {
  final List<LessonModel> _lessons = LessonsRepository.getAllLessons();
  Map<int, Map<String, dynamic>> _progress = {};
  bool _loading = true;
  bool _activated = false;
  String _deviceCode = '...';

  static const _stages = [
    'الأساسيات',
    'المصفوفات والدوال',
    'البرمجة الكائنية OOP',
  ];

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _stages.length, vsync: this);
    _loadData();
    ProgressNotifier.tick.addListener(_loadData);
  }

  @override
  void dispose() {
    ProgressNotifier.tick.removeListener(_loadData);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final data = await LocalDb.getAllProgress();
      final act = await LicenseService.isActivated();
      final code = await LicenseService.getDeviceRequestCode();
      if (!mounted) return;
      setState(() {
        _progress = data;
        _activated = act;
        _deviceCode = code;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Future<void> _copyDeviceCode() async {
    await Clipboard.setData(ClipboardData(text: _deviceCode));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ رمز الجهاز ✅')),
    );
  }

  Future<void> _openContactSheet() async {
    final uriCall = Uri.parse('tel:+218911313949');
    final uriWa = Uri.parse('https://wa.me/218911313949');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const Text(
                'هذا الدرس يحتاج تفعيل',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const Text(
                'للحصول على التفعيل وتفتيح كل الدروس، تواصل معنا:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              const Text(
                'المهندس: جمعة ضو',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'عين زارة - طريق المشتل - ليبيا',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.bgLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'رمز جهازك (أرسله لنا):',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _deviceCode,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, color: AppTheme.navy),
                      onPressed: _copyDeviceCode,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading:
                    const Icon(Icons.phone_android, color: AppTheme.navy),
                title: const Text('اتصال هاتفي'),
                subtitle: const Text('0911313949'),
                onTap: () {
                  Navigator.pop(context);
                  launchUrl(uriCall, mode: LaunchMode.externalApplication);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.chat_bubble_outline,
                  color: Color(0xFF25D366),
                ),
                title: const Text('واتساب'),
                subtitle: const Text('00218911313949'),
                onTap: () {
                  Navigator.pop(context);
                  launchUrl(uriWa, mode: LaunchMode.externalApplication);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الدروس'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: AppTheme.accentSand,
          tabs: _stages.map((s) => Tab(text: s)).toList(),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: _stages.map((stage) {
                final stageLessons =
                    _lessons.where((l) => l.stage == stage).toList();
                if (stageLessons.isEmpty) {
                  return Center(
                    child: Text(
                      'دروس مرحلة "$stage" قريباً',
                      style: const TextStyle(color: Colors.black54),
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: stageLessons.length,
                  itemBuilder: (context, i) {
                    final lesson = stageLessons[i];
                    final p = _progress[lesson.id];
                    final done = p != null;
                    final unlocked = lesson.id == 1 || _activated;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: unlocked
                                ? (done
                                    ? AppTheme.successGreen
                                    : AppTheme.navy)
                                : Colors.grey,
                            foregroundColor: Colors.white,
                            child: unlocked
                                ? Text('${lesson.id}')
                                : const Icon(Icons.lock, size: 18),
                          ),
                          title: Text(
                            lesson.title,
                            style:
                                const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              !unlocked
                                  ? 'مقفل • يحتاج تفعيل'
                                  : done
                                      ? 'مكتمل • ${p['score']}/${p['total']} (${p['grade']})'
                                      : 'متاح • لم يُختبر بعد',
                            ),
                          ),
                          trailing: Icon(
                            !unlocked
                                ? Icons.lock
                                : (done
                                    ? Icons.verified
                                    : Icons.chevron_left),
                            color: !unlocked
                                ? Colors.grey
                                : (done ? AppTheme.successGreen : null),
                          ),
                          onTap: () async {
                            if (!unlocked) {
                              _openContactSheet();
                              return;
                            }
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    LessonDetailScreen(lesson: lesson),
                              ),
                            );
                            _loadData();
                          },
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
    );
  }
}
