import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';

// المفتاح السري (نفسه اللي في التطبيق)
const String secretKey = 'CPP_LIBYA_SECRET_2026_JUMMA_DAW';

void main(List<String> args) {
  if (args.isEmpty) {
    print('الاستخدام: dart run tool/generate_license.dart <رمز_الجهاز>');
    exit(1);
  }

  final deviceCode = args.first.trim().toUpperCase();
  final payload = 'com.cpplibya.app|$deviceCode';

  final hmac = Hmac(sha256, utf8.encode(secretKey));
  final digest = hmac.convert(utf8.encode(payload));

  final token = '${deviceCode}.${digest.toString()}';

  print('===== رمز التفعيل لجهاز $deviceCode =====');
  print(token);
  print('==========================================');
}
