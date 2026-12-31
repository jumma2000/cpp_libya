import 'dart:math';

Future<String> getNativeDeviceId() async => 'fallback-device';

String getBrowserFingerprint() {
  // بصمة بسيطة: عشوائي + الوقت (يُخزن في SharedPreferences)
  final rand = Random();
  final code = List.generate(16, (_) => rand.nextInt(10)).join();
  return 'web_${DateTime.now().millisecondsSinceEpoch}_$code';
}
