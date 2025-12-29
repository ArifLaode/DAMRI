import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheService {
  static const String _key = 'scanned_qr';
  static const String _prefix = 'DMR';

  static bool _isValidQr(String qr) {
    return qr.startsWith(_prefix);
  }

  static Future<bool> saveQr(String qr) async {
    if (!_isValidQr(qr)) {
      debugPrint('QR ditolak (bukan $_prefix)');
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    final List<String> cached = prefs.getStringList(_key) ?? [];

    if (cached.contains(qr)) {
      debugPrint('QR sudah ada di cache');
      return false;
    }

    cached.add(qr);
    await prefs.setStringList(_key, cached);

    debugPrint('QR disimpan ke cache');
    return true;
  }

  static Future<List<String>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
