import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // يمنع إنشاء نسخة من الكلاس

  // ألوان النصوص
  static const textPrimary = Color(0xFF4A3FB0);   // السلوجان والعناوين (بنفسجي غامق)
  static const textBody = Color.fromARGB(255, 120, 108, 199);      // الجمل التوضيحية
  static const textHint = Color(0xFFAAAAAA);      // نصوص الحقول (للـ Login بعدين)

  // شريط التحميل
  static const progressFill = Color(0xFF7B7FE0);  // الجزء المملوء
  static const progressTrack = Colors.white;  
  static const buttonPrimary = Color(0xFF7B7FE0);   // خلفية زر الدخول / إنشاء حساب
  static const buttonText = Colors.white;           // نص الزر
  static const buttonDisabled = Color(0xFFC9CAEF);  // الزر وهو معطّل (مثلاً قبل الموافقة على الخصوصية)

  // ===== جديد: الحقول =====
  static const fieldBackground = Color(0xFFF7F5FC); // خلفية الحقل
  static const fieldBorder = Color(0xFFE6E3F5);     // إطار الحقل العادي
  static const fieldBorderFocused = Color(0xFF7B7FE0); // إطار الحقل لما تضغطي عليه
  static const fieldIcon = Color(0xFF6E6A9E);       // أيقونات الحقول (إيميل، قفل، شخص)

  // ===== جديد: الروابط والأخطاء =====
  static const link = Color(0xFF5A57C9);            // "نسيت كلمة المرور؟" و"إنشاء حساب جديد"
  static const error = Color(0xFFE05A6D);   
  static const screenBackground = Color(0xFFFBF8F3); // الكريمي        // رسائل الخطأ وإطار الحقل الغلط    // الجزء الفاضي
  static const cardBackground = Colors.white;
  static const cardBorder = Color(0xFFEDE9F8);
  static const fearScreenBackground = Color(0xFFFFFAEF); // كريمي زي التصميم
}

