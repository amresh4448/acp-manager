
import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF1E5AA8);
  static const secondary = Color(0xFF3B82F6);
  static const background = Color(0xFFF2F5F9);
  static const card = Color(0xFFFFFFFF);
  static const success = Color(0xFF2E9E4D);
  static const textDark = Color(0xFF1F2937);
  static const textLight = Color(0xFF6B7280);
  static const gradient =   LinearGradient( colors: [
    Color(0xFF1E5AA8),
    Color(0xFF3B82F6),],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

  static const gradientSuccess =   LinearGradient( colors: [
    Color(0xFF2E9E4D),
    Color(0xFF2E9E4D),],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

}
