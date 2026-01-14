import 'package:flutter/material.dart';

class AppColors {
  // تم تغيير اللون إلى أزرق أعمق وأكثر فخامة (Deep Blue / Navy)
  static const Color primary = Color.fromARGB(255, 42, 31, 161); 
  
  static const Color secondary = Color(0xFFFFC107); // أصفر ذهبي
  static const Color error = Color(0xFFD32F2F);
  
  // Light Mode Colors
  static const Color backgroundLight = Color(0xFFF8F9FA); // ليس أبيض ناصعاً، بل مائل للرمادي الخفيف جداً لراحة العين
  static const Color textLight = Color(0xFF1A1A1A); // أسود غير ناصع

  // Dark Mode Colors
  static const Color backgroundDark = Color(0xFF121212);
  static const Color textDark = Color.fromARGB(255, 255, 255, 255);
  static const Color surfaceDark = Color(0xFF1E1E1E);
}