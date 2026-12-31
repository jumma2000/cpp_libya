import 'package:flutter/material.dart';
import '../home/home_shell.dart';

class ActivationGate extends StatelessWidget {
  const ActivationGate({super.key});

  @override
  Widget build(BuildContext context) {
    // ندخل المستخدم للتطبيق مباشرة،
    // والفحص يكون داخل الشاشات (الدروس، الاختبارات، بنك الأسئلة).
    return const HomeShell();
  }
}
