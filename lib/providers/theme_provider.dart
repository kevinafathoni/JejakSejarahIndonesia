import 'package:flutter/foundation.dart';

// Tantangan latihan mandiri: tema gelap/terang
class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  void toggle() {
    _isDark = !_isDark;
    notifyListeners();
  }
}
