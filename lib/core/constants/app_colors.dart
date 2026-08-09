import 'package:flutter/material.dart';

class AppColors {
  // ብሩህ ገፅታ (Light Theme Colors)
  static const Color backgroundLight = Color(0xFFF9FAFB); // ንፁህ የሆነ ነጭ/ግራጫ ጀርባ
  static const Color textPrimaryLight = Color(0xFF111827); // ደማቅ ጥቁር ለዋና ጽሁፎች
  static const Color textSecondaryLight = Color(0xFF4B5563); // ደብዘዝ ያለ ጥቁር ለንዑስ ጽሁፎች

  // የጨለማ ገፅታ (Dark Theme Colors)
  static const Color backgroundDark = Color(0xFF0B0F19); // በጣም ደማቅ ሰማያዊ/ጥቁር (Premium Dark)
  static const Color textPrimaryDark = Color(0xFFF9FAFB);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);

  // የድርጅቱ ቀለሞች (Brand & Accent Colors)
  static const Color primaryBlue = Color(0xFF2563EB); // ደማቅ ሰማያዊ
  static const Color accentBlue = Color(0xFF3B82F6);

  // ግሬዲየንት ቀለሞች (Gradient) - ለዘመናዊ እይታ
  static const Color premiumGradientStart = Color(0xFF1E3A8A);
  static const Color premiumGradientEnd = Color(0xFF3B82F6);

  // እረሩን ለማጥፋት የተጨመሩ አዲሶቹ የ Glassmorphism ቀለማት
  static final Color glassLight = Colors.white.withOpacity(0.6);
  static final Color glassDark = const Color(0xFF1F2937).withOpacity(0.4);
  static final Color shadowColor = Colors.black.withOpacity(0.08);
}