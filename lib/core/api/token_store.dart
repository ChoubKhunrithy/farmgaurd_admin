import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the admin JWT in memory and in secure storage.
class TokenStore {
  static const String _key = 'farmguard_admin_token';
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static String? _token;

  static String? get token => _token;

  static Future<void> load() async {
    _token = await _storage.read(key: _key);
  }

  static Future<void> save(String token) async {
    _token = token;
    await _storage.write(key: _key, value: token);
  }

  static Future<void> clear() async {
    _token = null;
    await _storage.delete(key: _key);
  }
}
