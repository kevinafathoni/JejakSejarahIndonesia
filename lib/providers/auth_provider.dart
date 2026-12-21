import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan akun (hash kata sandi) di perangkat dan status sign in.
class AuthProvider extends ChangeNotifier {
  SharedPreferences? _prefs;
  Map<String, dynamic> _accounts = {};

  bool _isSignedIn = false;
  String _username = '';
  String _fullName = '';

  bool get isSignedIn => _isSignedIn;
  String get username => _username;
  String get fullName => _fullName;

  /// Dipanggil sekali di main() sebelum runApp.
  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    final raw = _prefs!.getString('accounts');
    if (raw != null) {
      _accounts = Map<String, dynamic>.from(jsonDecode(raw) as Map);
    }
  }

  String _hash(String password) =>
      sha256.convert(utf8.encode(password)).toString();

  Future<void> _save() async {
    await _prefs?.setString('accounts', jsonEncode(_accounts));
  }

  /// Mengembalikan pesan error, atau null jika berhasil.
  Future<String?> signUp({
    required String fullName,
    required String username,
    required String password,
  }) async {
    final key = username.trim().toLowerCase();
    if (_accounts.containsKey(key)) {
      return 'Nama pengguna sudah dipakai';
    }
    _accounts[key] = {
      'fullName': fullName.trim(),
      'hash': _hash(password),
    };
    await _save();
    return null;
  }

  /// true jika nama pengguna dan kata sandi cocok.
  Future<bool> signIn(String username, String password) async {
    final key = username.trim().toLowerCase();
    final account = _accounts[key];
    if (account == null) return false;
    if ((account as Map)['hash'] != _hash(password)) return false;

    _isSignedIn = true;
    _username = key;
    _fullName = (account['fullName'] ?? '') as String;
    notifyListeners();
    return true;
  }

  void signOut() {
    _isSignedIn = false;
    _username = '';
    _fullName = '';
    notifyListeners();
  }

  Future<void> updateFullName(String name) async {
    if (!_isSignedIn) return;
    _fullName = name.trim();
    final account = Map<String, dynamic>.from(_accounts[_username] as Map);
    account['fullName'] = _fullName;
    _accounts[_username] = account;
    await _save();
    notifyListeners();
  }
}
