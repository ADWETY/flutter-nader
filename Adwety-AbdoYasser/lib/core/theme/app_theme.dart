import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.background,
    // إعدادات النصوص الشاملة - نستخدم TextStyle عادي لضمان الثبات
    textTheme: TextTheme(
      // titleMedium هو المسؤول عن النص داخل حقول الإدخال
      titleMedium: TextStyle(
        color: Colors.black, 
        fontSize: 16.sp, 
        fontWeight: FontWeight.w500
      ),
      bodyLarge: TextStyle(color: Colors.black, fontSize: 16.sp),
      bodyMedium: TextStyle(color: Colors.black87, fontSize: 14.sp),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14.sp),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF101213),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        color: Colors.white, 
        fontSize: 16.sp, 
        fontWeight: FontWeight.w500
      ),
      bodyLarge: TextStyle(color: Colors.white, fontSize: 16.sp),
      bodyMedium: TextStyle(color: Colors.white70, fontSize: 14.sp),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      hintStyle: TextStyle(color: Colors.white38, fontSize: 14.sp),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
  );
}
