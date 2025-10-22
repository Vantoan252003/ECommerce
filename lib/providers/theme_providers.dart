import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 🔄 ChangeNotifier: class thông báo cho UI biết khi dữ liệu thay đổi
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  // - ThemeMode: chế độ hiện tại (sáng / tối / theo hệ thống)
  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadTheme(); // Gọi khi khởi tạo để load theme đã lưu
  }

  void toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);
    notifyListeners(); // - báo cho UI rebuild lại
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDarkMode') ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
