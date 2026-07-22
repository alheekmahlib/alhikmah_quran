import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// ThemeController — مُدمج من نسخة alquranalkareem (الواجهة) مع ثيم
/// alheekmahlib_quran الحالي (emerald + parchment) وعقد iframe (postMessage).
///
/// يُستخدم في كود صفحة القرآن المنقول عبر:
///   - `ThemeController.instance.isDarkMode`
///   - `ThemeController.instance.currentFontFamily`
///   - `themeCtrl` (اختصار شائع في quran.dart)
class ThemeController extends GetxController {
  static ThemeController get instance =>
      GetInstance().putOrFind(() => ThemeController());

  /// مفتاح التخزين للثيم ('light' | 'dark').
  static const _storageKey = 'alheekmah_quran_theme';

  final _storage = GetStorage();

  /// 'light' | 'dark'
  final RxString themeId = 'light'.obs;

  /// يدعم قيمة ابتدائية من query param ?theme=dark (للتحكم من الموقع الأم).
  void init() {
    final stored = _storage.read<String>(_storageKey);
    if (stored == 'dark' || stored == 'light') {
      themeId.value = stored!;
    } else {
      // افتراضي: نتبع النظام
      final sysDark =
          WidgetsBinding.instance.platformDispatcher.platformBrightness ==
              Brightness.dark;
      themeId.value = sysDark ? 'dark' : 'light';
    }
  }

  /// يضبط الثيم من خارج الكنترولر (من query param أو postMessage أو زر التبديل).
  void setTheme(String id) {
    if (id != 'light' && id != 'dark') return;
    themeId.value = id;
    _storage.write(_storageKey, id);
    Get.forceAppUpdate();
  }

  /// يضبط الثيم من postMessage مع تمرير backgroundColor اختياري.
  void setThemeFromParent(String mode, {String? bgColor}) {
    setTheme(mode);
  }

  void toggle() => setTheme(isDarkMode ? 'light' : 'dark');

  bool get isDarkMode => themeId.value == 'dark';
  ThemeMode get themeMode => isDarkMode ? ThemeMode.dark : ThemeMode.light;
}
