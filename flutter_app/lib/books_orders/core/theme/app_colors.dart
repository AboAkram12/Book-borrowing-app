import 'package:flutter/material.dart';

class AppColors {
  static final ValueNotifier<bool> darkMode = ValueNotifier<bool>(false);
  static bool get isDark => darkMode.value;

  static Color get ink => isDark ? const Color(0xFFF3F0FF) : const Color(0xFF1C134C);
  static Color get surface => isDark ? const Color(0xFF211D2D) : Colors.white;
  static Color get canvas => isDark ? const Color(0xFF15131D) : const Color(0xFFF8F7FC);
  static Color get lilac => isDark ? const Color(0xFF342B4A) : const Color(0xFFF0EBFF);
  static Color get border => isDark ? const Color(0xFF40394F) : const Color(0xFFE8E4F1);
  static Color get muted => isDark ? const Color(0xFFB8B1C8) : const Color(0xFF77738F);
  static const purple = Color(0xFF6E3FE3);
  static const violet = Color(0xFF8140E5);
  static const pink = Color(0xFFC158EA);
  static const green = Color(0xFF21845B);
  static const amber = Color(0xFFB7791F);
  static const red = Color(0xFFBD3D5B);

  static const buttonGradient = LinearGradient(
    colors: [Color(0xFF4B35E6), Color(0xFF8140E5), Color(0xFF9B45E6), Color(0xFFC158EA)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
