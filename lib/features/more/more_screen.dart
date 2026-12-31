import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../data/seeds/lessons_repository.dart';
import '../../data/services/local_db.dart';
import 'activation_screen.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  bool _teacherMode = false;

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إعادة ضبط التقدم'),
        content: const Text(
          'هل أنت متأكد من مسح كل النتائج والتقدم؟ لا يمكن التراجع.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'مسح',
              style: TextStyle(color: AppTheme.errorRed),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await LocalDb.resetAllProgress();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم مسح كل التقدم ✅')),
    );
  }

  Future<void> _launch(Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذّر فتح الرابط')),
      );
    }
  }

  void _showAbout() {
    final totalLessons = LessonsRepository.getAllLessons().length;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Row(
          children: [
            Icon(Icons.info_outline, color: AppTheme.navy),
            SizedBox(width: 8),
            Text(
              'حول التطبيق',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'C++ بالليبي',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'الإصدار 1.0.0',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Text(
              'تطبيق تعليمي متكامل لتعلم لغة C++ باللهجة الليبية، يعمل بدون إنترنت، وفق المنهج الليبي. عدد الدروس الحالي: $totalLessons.',
              style: const TextStyle(fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 12),
            const Text(
              'إعداد: جمعة ضو',
              style: TextStyle(
                fontSize: 14,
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
            const Text(
              'صُنع بحب لطلبة ليبيا 🇱🇾',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المزيد')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // وضع الأستاذ
          Card(
            child: SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              secondary: const CircleAvatar(
                backgroundColor: AppTheme.navy,
                foregroundColor: Colors.white,
                child: Icon(Icons.co_present_outlined),
              ),
              title: const Text(
                'وضع الأستاذ',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'يعرض ملاحظات ونقاط للتركيز عليها أثناء الشرح',
              ),
              value: _teacherMode,
              activeColor: AppTheme.navy,
              onChanged: (v) => setState(() => _teacherMode = v),
            ),
          ),

          if (_teacherMode) ...[
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      children: [
                        Icon(Icons.lightbulb_outline, color: AppTheme.navy),
                        SizedBox(width: 8),
                        Text(
                          'نقاط للتركيز أثناء الشرح',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    _TeacherBullet(
                      'ابدأ كل محور بمثال عملي قصير قبل الشرح النظري.',
                    ),
                    _TeacherBullet(
                      'ركّز على الفرق بين = و ==، وعلى الفهرسة من الصفر في المصفوفات.',
                    ),
                    _TeacherBullet(
                      'اسأل الطلبة "ماذا يطبع الكود؟" قبل تشغيله لتنمية التفكير.',
                    ),
                    _TeacherBullet(
                      'ذكّرهم دايماً إن أسئلة الامتحان بالمصطلحات الإنجليزية.',
                    ),
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: 16),

          // الإعدادات + حول التطبيق
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.settings_outlined, color: AppTheme.navy),
                  title: const Text('الإعدادات'),
                  subtitle: const Text('إعادة ضبط التقدم'),
                  trailing: const Icon(Icons.chevron_left),
                  onTap: _confirmReset,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline, color: AppTheme.navy),
                  title: const Text('حول التطبيق'),
                  trailing: const Icon(Icons.chevron_left),
                  onTap: _showAbout,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // تفعيل التطبيق
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppTheme.accentSand,
                foregroundColor: AppTheme.navy,
                child: Icon(Icons.lock_outline),
              ),
              title: const Text(
                'تفعيل التطبيق',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('أدخل رمز التفعيل لربط جهازك'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ActivationScreen()),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // اتصل بنا
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppTheme.accentSand,
                foregroundColor: AppTheme.navy,
                child: Icon(Icons.call_outlined),
              ),
              title: const Text(
                'اتصل بنا',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('للطلب أو الاستفسار عن التطبيق'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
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
                            'تواصل معنا',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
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
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ListTile(
                            leading: const Icon(
                              Icons.phone_android,
                              color: AppTheme.navy,
                            ),
                            title: const Text('اتصال هاتفي'),
                            subtitle: const Text('0911313949'),
                            onTap: () {
                              Navigator.pop(context);
                              _launch(Uri.parse('tel:+218911313949'));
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
                              _launch(
                                Uri.parse('https://wa.me/218911313949'),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),
          const Center(
            child: Text(
              'صُنع بحب لطلبة ليبيا 🇱🇾',
              style: TextStyle(color: Colors.black45, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _TeacherBullet extends StatelessWidget {
  final String text;

  const _TeacherBullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: TextStyle(fontWeight: FontWeight.w700)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
