import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> _favorites = {};
  String? _user; // akun yang sedang aktif (untuk menyimpan favorit)

  int get count => _favorites.length;

  bool isFavorite(String name) => _favorites.contains(name);

  /// Dipanggil setelah sign in: gabungkan favorit tersimpan milik akun ini.
  Future<void> loadFor(String username) async {
    _user = username.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    _favorites.addAll(prefs.getStringList('fav_$_user') ?? []);
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    if (_user == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('fav_$_user', _favorites.toList());
  }

  void toggle(String name) {
    if (_favorites.contains(name)) {
      _favorites.remove(name);
    } else {
      _favorites.add(name);
    }
    notifyListeners();
    _save();
  }

  // Latihan mandiri 3: saat sign out favorit di layar dikosongkan
  // (data tersimpan milik akun tidak dihapus).
  void clearAll() {
    _favorites.clear();
    _user = null;
    notifyListeners();
  }

  /// Hapus semua favorit secara permanen (tombol di layar Favorit).
  Future<void> removeAll() async {
    _favorites.clear();
    notifyListeners();
    await _save();
  }
}
