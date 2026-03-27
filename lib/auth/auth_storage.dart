import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class AuthStorage {
  Future<void> saveToken(String token);
  Future<String?> readToken();
  Future<void> clear();
}

class MobileSecureStorage implements AuthStorage {
  final _sec = const FlutterSecureStorage();
  static const _k = 'auth_token';

  @override
  Future<void> saveToken(String token) => _sec.write(key: _k, value: token);

  @override
  Future<String?> readToken() => _sec.read(key: _k);

  @override
  Future<void> clear() => _sec.delete(key: _k);
}

class WebPrefsStorage implements AuthStorage {
  static const _k = 'auth_token';

  @override
  Future<void> saveToken(String token) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_k, token);
  }

  @override
  Future<String?> readToken() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_k);
  }

  @override
  Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_k);
  }
}

AuthStorage createAuthStorage() => kIsWeb ? WebPrefsStorage() : MobileSecureStorage();