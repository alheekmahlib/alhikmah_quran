import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ثيمات القرآن — أخضر زمردي فاتح + داكن.
/// مطابقة لموقع Next.js v2 (alheekmahlib_website_v2).
class AppThemes {
  /// الخط الافتراضي المطبّق على كل النصوص التي لا تحدد خطاً صراحةً.
  /// (نص المصحف وخطوط quran_library المكتوبة صلباً مثل cairo/surahName لا تتأثر.)
  static const String defaultFontFamily = 'zain';

  static final ThemeData light = _buildLightTheme();
  static final ThemeData dark = _buildDarkTheme();

  /// يطبّق [defaultFontFamily] على كل أنماط TextTheme حتى يرثه أي نص بدون خط صريح.
  static TextTheme _withDefaultFont(TextTheme base) {
    return base.apply(fontFamily: defaultFontFamily);
  }

  // ===== فاتح: أخضر زمردي على ورقي دافئ =====
  static ThemeData _buildLightTheme() {
    return ThemeData.light(useMaterial3: true).copyWith(
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      // الخط الافتراضي للتطبيق كله (بدون التأثير على نص المصحف وخطوط quran_library الصلبة).
      textTheme: _withDefaultFont(
        ThemeData.light(useMaterial3: true).textTheme,
      ),
      primaryTextTheme: _withDefaultFont(
        ThemeData.light(useMaterial3: true).primaryTextTheme,
      ),
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xff2D6A4F),
        onPrimary: Color(0xffFFFEF8),
        secondary: Color(0xff52B788),
        onSecondary: Color(0xffFFFEF8),
        error: Color(0xffE53935),
        onError: Color(0xffFFFEF8),
        surface: Color(0xffFFFEF8),
        onSurface: Color(0xff2A1F12),
        inversePrimary: Color(0xff000000),
        inverseSurface: Color(0xff2D6A4F),
        primaryContainer: Color(0xffFBF7EE),
        onPrimaryContainer: Color(0xff2D6A4F),
        onInverseSurface: Color(0xffFFFEF8),
        surfaceContainer: Color(0xffFBF7EE),
        surfaceContainerHigh: Color(0xffF8F2E2),
        surfaceContainerHighest: Color(0xffF2EBD7),
        surfaceContainerLow: Color(0xffFDF8EC),
        surfaceContainerLowest: Color(0xffFFFEF8),
        outline: Color(0xffD9D4C3),
        outlineVariant: Color(0xffE8E2D2),
        scrim: Color(0xff000000),
        shadow: Color(0xff2A1F12),
        tertiary: Color(0xff52B788),
        onTertiary: Color(0xffFFFEF8),
        tertiaryContainer: Color(0xffB7E4C7),
        onTertiaryContainer: Color(0xff1B4332),
        errorContainer: Color(0xffFFEBEE),
        onErrorContainer: Color(0xffB71C1C),
      ),
      primaryColor: const Color(0xff2D6A4F),
      primaryColorLight: const Color(0xff52B788),
      primaryColorDark: const Color(0xff1B4332),
      dividerColor: const Color(0xffD9D4C3),
      highlightColor: const Color(0xff2D6A4F).withValues(alpha: 0.1),
      scaffoldBackgroundColor: const Color(0xffFBF7EE),
      canvasColor: const Color(0xffFFFEF8),
      hoverColor: const Color(0xffFFFEF8).withValues(alpha: 0.3),
      disabledColor: const Color(0xff000000).withValues(alpha: 0.3),
      hintColor: const Color(0xff6B5A42),
      focusColor: const Color(0xff2D6A4F),
      secondaryHeaderColor: const Color(0xff52B788),
      cardColor: const Color(0xffFFFEF8),
      dividerTheme: const DividerThemeData(color: Color(0xffD9D4C3)),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: const Color(0xff2D6A4F).withValues(alpha: 0.25),
        selectionHandleColor: const Color(0xff2D6A4F),
      ),
      cupertinoOverrideTheme: const CupertinoThemeData(
        primaryColor: Color(0xff2D6A4F),
      ),
    );
  }

  // ===== داكن: أخضر زمردي على خلفية داكنة =====
  static ThemeData _buildDarkTheme() {
    return ThemeData.dark(useMaterial3: true).copyWith(
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      // الخط الافتراضي للتطبيق كله (بدون التأثير على نص المصحف وخطوط quran_library الصلبة).
      textTheme: _withDefaultFont(
        ThemeData.dark(useMaterial3: true).textTheme,
      ),
      primaryTextTheme: _withDefaultFont(
        ThemeData.dark(useMaterial3: true).primaryTextTheme,
      ),
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xff52B788),
        onPrimary: Color(0xff0F1814),
        secondary: Color(0xff74C69D),
        onSecondary: Color(0xff0F1814),
        error: Color(0xffEF5350),
        onError: Color(0xff0F1814),
        surface: Color(0xff18241D),
        onSurface: Color(0xffF5EBD6),
        inversePrimary: Color(0xffFFFFFF),
        inverseSurface: Color(0xff2D6A4F),
        primaryContainer: Color(0xff1F2F25),
        onPrimaryContainer: Color(0xff52B788),
        onInverseSurface: Color(0xff0F1814),
        surfaceContainer: Color(0xff0F1814),
        surfaceContainerHigh: Color(0xff1F2F25),
        surfaceContainerHighest: Color(0xff282015),
        surfaceContainerLow: Color(0xff15110B),
        surfaceContainerLowest: Color(0xff0A120E),
        outline: Color(0xff2D3D33),
        outlineVariant: Color(0xff1F2F25),
        scrim: Color(0xff000000),
        shadow: Color(0xff000000),
        tertiary: Color(0xff74C69D),
        onTertiary: Color(0xff0F1814),
        tertiaryContainer: Color(0xff2D6A4F),
        onTertiaryContainer: Color(0xffB7E4C7),
        errorContainer: Color(0xff3E1B1B),
        onErrorContainer: Color(0xffEF9A9A),
      ),
      primaryColor: const Color(0xff52B788),
      primaryColorLight: const Color(0xff74C69D),
      primaryColorDark: const Color(0xff2D6A4F),
      dividerColor: const Color(0xff2D3D33),
      highlightColor: const Color(0xff52B788).withValues(alpha: 0.15),
      scaffoldBackgroundColor: const Color(0xff0F1814),
      canvasColor: const Color(0xff18241D),
      hoverColor: const Color(0xffF5EBD6).withValues(alpha: 0.08),
      disabledColor: const Color(0xffFFFFFF).withValues(alpha: 0.3),
      hintColor: const Color(0xffA8B5A8),
      focusColor: const Color(0xff52B788),
      secondaryHeaderColor: const Color(0xff52B788),
      cardColor: const Color(0xff18241D),
      dividerTheme: const DividerThemeData(color: Color(0xff2D3D33)),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: const Color(0xff52B788).withValues(alpha: 0.3),
        selectionHandleColor: const Color(0xff52B788),
      ),
      cupertinoOverrideTheme: const CupertinoThemeData(
        primaryColor: Color(0xff52B788),
      ),
    );
  }
}
