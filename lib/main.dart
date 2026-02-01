import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
  GetMaterialApp(
  title: "ACP Manager",

  debugShowCheckedModeBanner: false,

  initialRoute: AppPages.INITIAL,
  getPages: AppPages.routes,

  // 🎨 App Theme
  theme: ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: const Color(0xFFF2F5F9),

    primaryColor: const Color(0xFF1E5AA8),

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1E5AA8),
      primary: const Color(0xFF1E5AA8),
      secondary: const Color(0xFF3B82F6),
      background: const Color(0xFFF2F5F9),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E5AA8),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),


    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(color: Color(0xFF6B7280)),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1E5AA8),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1F2937),
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFF1F2937),
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        color: Color(0xFF6B7280),
      ),
    ),
  ),

  // 🌊 Smooth navigation animation
  defaultTransition: Transition.cupertino,

  // 🧠 Better error visibility (optional)
  enableLog: true,
),
  );
}
