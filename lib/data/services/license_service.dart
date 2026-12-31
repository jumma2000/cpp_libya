import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

// شرط: نستورد device_info_plus فقط لغير الويب
import 'license_service_io.dart'
    if (dart.library.html) 'license_service_web.dart' as platform;

class LicenseService {
  LicenseService._();

  static const String secretKey = 'CPP_LIBYA_SECRET_2026_JUMMA_DAW';
  static const String _prefsKey = 'license_token';
  static const String _deviceKey = 'device_code_web';

  /// يرجع رمز الجهاز (8 أحرف) — يشتغل على الويب والأندرويد
  static Future<String> getDeviceRequestCode() async {
    String raw;

    if (kIsWeb) {
      // على الويب: نستخدم UUID محفوظ في المتصفح (أو نولده أول مرة)
      final prefs = await SharedPreferences.getInstance();
      String? saved = prefs.getString(_deviceKey);
      if (saved == null) {
        saved = platform.getBrowserFingerprint();
        await prefs.setString(_deviceKey, saved);
      }
      raw = saved;
    } else {
      // على الأندرويد/غيره: نستخدم معلومات الجهاز
      raw = await platform.getNativeDeviceId();
    }

    final hash = sha256.convert(utf8.encode(raw)).toString();
    return hash.substring(0, 8).toUpperCase();
  }

  static Future<bool> verifyToken(String token) async {
    try {
      final parts = token.trim().split('.');
      if (parts.length != 2) return false;
      final tokenDeviceCode = parts[0].toUpperCase();
      final tokenSignature = parts[1];
      final localDeviceCode = await getDeviceRequestCode();
      if (tokenDeviceCode != localDeviceCode) return false;
      final payload = 'com.cpplibya.app|$localDeviceCode';
      final hmac = Hmac(sha256, utf8.encode(secretKey));
      final expectedSignature = hmac.convert(utf8.encode(payload)).toString();
      return tokenSignature == expectedSignature;
    } catch (_) {
      return false;
    }
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, token);
  }

  static Future<String?> getSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefsKey);
  }

  static Future<bool> isActivated() async {
    final saved = await getSavedToken();
    if (saved == null) return false;
    return verifyToken(saved);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }
}
