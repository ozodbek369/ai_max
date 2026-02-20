import 'package:flutter/material.dart';

/// AppColors – ilovaning barcha ranglari jamlangan joy.
/// Real AI ilovalarda dark theme asosiy bo‘lganligi uchun
/// asosiy ranglar ham dark & neon style’da tanlangan.
class AppColors {
  // ----------------------------
  // 🔵 Primary (asosiy ranglar)
  // ----------------------------
  
  /// Ilovaning asosiy brand rangi
  static const Color primary = Color(0xFF4F46E5); // Indigo

  /// Primary’ning sal yumshoq versiyasi (button hover, gradient)
  static const Color primaryLight = Color(0xFF6366F1);

  /// Primary’ning qoraroq versiyasi (shadow, border)
  static const Color primaryDark = Color(0xFF312E81);

  // ----------------------------
  // ⚫ Background ranglar
  // ----------------------------

  /// App asosiy background (dark minimal UI)
  static const Color bg = Color(0xFF0F0F14);

  /// Screen ichidagi kartalar, konteynerlar uchun
  static const Color bgSecondary = Color(0xFF1A1A22);

  /// Yengil panel (modal bottomsheet, dialog)
  static const Color bgSoft = Color(0xFF23232D);

  // ----------------------------
  // ⚪ Text ranglari
  // ----------------------------

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB5B5C3); // kulrang matn
  static const Color textDisabled = Color(0xFF6B7280);

  // ----------------------------
  // 🟡 Star (credits) ranglari
  // ----------------------------

  static const Color star = Color(0xFFFFD700); // Gold
  static const Color starDark = Color(0xFFC5A200);

  // ----------------------------
  // 🟢 Success, 🟠 Warning, 🔴 Error
  // ----------------------------

  static const Color success = Color(0xFF10B981); // green
  static const Color warning = Color(0xFFF59E0B); // orange
  static const Color error = Color(0xFFEF4444);   // red

  // ----------------------------
  // 🔵 Special (AI glow effects)
  // ----------------------------

  /// AI highlight effektlari uchun (neon)
  static const Color aiBlue = Color(0xFF00D1FF);

  /// Glow (loading, generation animation)
  static const Color aiPurple = Color(0xFF8B5CF6);
}