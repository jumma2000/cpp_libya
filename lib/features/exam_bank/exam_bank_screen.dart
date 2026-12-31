import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../data/seeds/exam_bank_seed.dart';
import '../../data/services/license_service.dart';
import '../../data/services/progress_notifier.dart';

class ExamBankScreen extends StatefulWidget {
  const ExamBankScreen({super.key});

  @override
  State<ExamBankScreen> createState() => _ExamBankScreenState();
}

class _ExamBankScreenState extends State<ExamBankScreen>
    with SingleTickerProviderStateMixin {
  static const _sections = [
    'نظري',
    'اختيار من متعدد',
    'صح أو خطأ',
    'أكمل الفراغ',
    'أكواد عملية',
    'موضوعات متقدمة',
  ];

  late final TabController _tabController;
  bool _loading = true;
  bool _activated = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _sections.length, vsync: this);
    _checkActivation();
    ProgressNotifier.tick.addListener(_checkActivation);
  }

  @override
  void dispose() {
    ProgressNotifier.tick.removeListener(_checkActivation);
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _checkActivation() async {
    final act = await LicenseService.isActivated();
    if (!mounted) return;
    setState(() {
      _activated = act;
      _loading = false;
    });
  }

  Future<void> _openContactSheet() async {
    final uriCall = Uri.parse('tel:+218911313949');
    final uriWa = Uri.parse('https://wa.me/218911313949');
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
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
                'بنك الأسئلة يحتاج تفعيل',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              const Text(
                'للحصول على التفعيل وتفتيح بنك الأسئلة وكل الدروس، تواصل معنا:',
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
              const SizedBox(height: 14),
              ListTile(
                leading: const Icon(Icons.phone_android, color: AppTheme.navy),
                title: const Text('اتصال هاتفي'),
                subtitle: const Text('0911313949'),
                onTap: () {
                  Navigator.pop(context);
                  launchUrl(uriCall, mode: LaunchMode.externalApplication);
                },
              ),
              ListTile(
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
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_activated) {
      return Scaffold(
        appBar: AppBar(title: const Text('بنك الأسئلة')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline,
                    size: 64, color: AppTheme.navy),
                const SizedBox(height: 16),
                const Text(
                  'بنك الأسئلة يحتاج تفعيل التطبيق',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.navy,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'فعّل التطبيق أولاً للوصول إلى جميع الأسئلة والإجابات النموذجية.',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _openContactSheet,
                  icon: const Icon(Icons.call),
                  label: const Text('تواصل للتفعيل'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final all = ExamBankSeed.rawQuestions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('بنك الأسئلة'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: AppTheme.accentSand,
          tabs: _sections.map((s) => Tab(text: s)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _sections.map((section) {
          final items = all.where((q) => q['section'] == section).toList();
          if (items.isEmpty) {
            return Center(
              child: Text(
                'لا توجد أسئلة في قسم "$section" حالياً',
                style: const TextStyle(color: Colors.black54),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _QuestionCard(
                  index: i + 1,
                  question: items[i],
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}

class _QuestionCard extends StatefulWidget {
  final int index;
  final Map<String, dynamic> question;

  const _QuestionCard({
    required this.index,
    required this.question,
  });

  @override
  State<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<_QuestionCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final q = widget.question;
    final questionText = q['question'] as String;
    final answerText = q['answer'] as String;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() => _expanded = !_expanded),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: AppTheme.navy,
                    foregroundColor: Colors.white,
                    child: Text(
                      '${widget.index}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      questionText,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppTheme.navy,
                  ),
                ],
              ),
              if (_expanded) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.successGreen),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline,
                            color: AppTheme.successGreen,
                            size: 18,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'الإجابة النموذجية',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.successGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        answerText,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
