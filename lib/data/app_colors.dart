import 'package:flutter/material.dart';

class AppColors {
  // 1. Primary Colors (App ka main theme)
  static const Color primary = Color(0xFFE23744);      // Zomato Red - Main buttons aur branding ke liye
  static const Color primaryDark = Color(0xFF9C1C26);  // Deep Red - Dark headers ya pressed state ke liye
  static const Color accent = Color(0xFFF4F6FB);       // Light Greyish Blue - Background panels ke liye

  // 2. Text Colors (Padhne me easy ho isliye)
  static const Color textPrimary = Color(0xFF1C1C1C);  // Deep Black - Food Title aur main headings ke liye
  static const Color textSecondary = Color(0xFF696969);// Muted Grey - Food History aur subtitles ke liye
  static const Color textLight = Color(0xFF9C9C9C);    // Light Grey - Chote hints ya disabled text ke liye

  // 3. Status & Price Colors
  static const Color priceGreen = Color(0xFF257A3E);   // Price Green - Rupees (₹) text ko display karne ke liye
  static const Color ratingGold = Color(0xFFE1B000);   // Star Gold - Stars aur reviews ke liye

  // 4. Background & Card Colors
  static const Color background = Color(0xFFF9F9F9);   // Off-White - Pure app ka main background screen
  static const Color cardBackground = Colors.white;    // Pure White - GridView ke andar ke cards ke liye
  static const Color shadowColor = Color(0x1A000000);  // Soft Black - Cards ke niche halki shadow dene ke liye
}
