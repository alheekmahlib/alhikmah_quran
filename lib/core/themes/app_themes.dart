import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// لوحة الألوان المعتمدة للتصميم النهائي (ورقي دافئ + بني + ذهبي).
/// مطابقة للعينة 11 في design_samples/11-final-warm-parchment.html
class AppThemes {
  static final ThemeData light = _buildLightTheme();
  static final ThemeData dark = _buildDarkTheme();

  // ===== ألوان العينة المعتمدة =====
  // فاتح
  static const Color lightBg = Color(0xFFFBF7EE); // ورقي دافئ
  static const Color lightPaper = Color(0xFFFFFEF8); // ورق نقي
  static const Color lightInk = Color(0xFF2A1F12); // بني إسبريسو عميق
  static const Color lightBrown = Color(0xFF8B6F47); // بني متوسط
  static const Color lightGold = Color(0xFFC9962B); // ذهبي عسلي
  static const Color lightGoldBright = Color(0xFFE0B341); // ذهبي لامع
  static const Color lightRule = Color(0xFFD9CCAE); // حدود دافئة

  // داكن
  static const Color darkBg = Color(0xFF1A1410); // بني فاحم
  static const Color darkSurface = Color(0xFF241C14); // سطح داكن
  static const Color darkInk = Color(0xFFF5EBD6); // كريمي للنص
  static const Color darkGold = Color(0xFFE0B341); // ذهبي لامع
  static const Color darkGoldSoft = Color(0xFFE8C97A); // ذهبي ناعم
  static const Color darkBrown = Color(0xFF8B6F47); // بني

  static ThemeData _buildLightTheme() {
    const seed = Color(0xFFC9962B); // ذهبي عسلي
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
      surface: lightPaper,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme.copyWith(
        primary: lightGold,
        onPrimary: lightPaper,
        secondary: lightBrown,
        onSecondary: lightPaper,
        surface: lightPaper,
        onSurface: lightInk,
        surfaceContainerHighest: const Color(0xFFF2EBD7),
        surfaceContainerHigh: const Color(0xFFF8F2E2),
        surfaceContainerLow: const Color(0xFFFDF8EC),
        surfaceContainerLowest: lightPaper,
        outline: lightRule,
        outlineVariant: const Color(0xFFE8DFC8),
      ),
      primaryColor: lightGold,
      scaffoldBackgroundColor: lightBg,
      dividerColor: lightRule,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        color: lightPaper,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: lightGold,
          foregroundColor: lightPaper,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: lightInk,
          side: const BorderSide(color: lightRule),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      chipTheme: ChipThemeData(
        labelStyle: const TextStyle(fontFamily: 'cairo', height: 1.3),
        selectedColor: lightGold.withValues(alpha: .16),
        side: BorderSide(color: lightGold.withValues(alpha: 0.25)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: lightGold.withValues(alpha: 0.25),
        selectionHandleColor: lightGold,
      ),
      cupertinoOverrideTheme: const CupertinoThemeData(primaryColor: seed),
    );
  }

  static ThemeData _buildDarkTheme() {
    const seed = Color(0xFFE0B341); // ذهبي لامع
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
      surface: darkSurface,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme.copyWith(
        primary: darkGold,
        onPrimary: darkBg,
        secondary: darkBrown,
        onSecondary: darkInk,
        surface: darkSurface,
        onSurface: darkInk,
        surfaceContainerHighest: const Color(0xFF2D2418),
        surfaceContainerHigh: const Color(0xFF282015),
        surfaceContainerLow: const Color(0xFF1F1810),
        surfaceContainerLowest: const Color(0xFF15110B),
        outline: const Color(0xFF3D2E1A),
        outlineVariant: const Color(0xFF2D2218),
      ),
      primaryColor: darkGold,
      scaffoldBackgroundColor: darkBg,
      dividerColor: const Color(0xFF3D2E1A),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        color: darkSurface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: darkGold,
          foregroundColor: darkBg,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: darkInk,
          side: const BorderSide(color: Color(0xFF3D2E1A)),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      chipTheme: ChipThemeData(
        labelStyle: const TextStyle(fontFamily: 'cairo', height: 1.3),
        selectedColor: darkGold.withValues(alpha: .16),
        side: BorderSide(color: darkGold.withValues(alpha: 0.25)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: darkGold.withValues(alpha: 0.25),
        selectionHandleColor: darkGold,
      ),
      cupertinoOverrideTheme: const CupertinoThemeData(primaryColor: seed),
    );
  }
}
