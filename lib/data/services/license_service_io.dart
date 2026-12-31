import 'package:device_info_plus/device_info_plus.dart';

Future<String> getNativeDeviceId() async {
  final deviceInfo = DeviceInfoPlugin();
  try {
    final androidInfo = await deviceInfo.androidInfo;
    return '${androidInfo.brand}_${androidInfo.model}_${androidInfo.hardware}_${androidInfo.fingerprint}';
  } catch (_) {
    return 'fallback-device';
  }
}

String getBrowserFingerprint() => 'fallback-web';
