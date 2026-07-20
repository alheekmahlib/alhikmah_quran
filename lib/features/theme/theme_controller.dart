import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// يدير حالة الثيم (فاتح/داكن) مع حفظها محليًا.
/// مُصمَّم للعمل مستقلًا داخل iframe (دون اعتماد على الـ parent).
class ThemeController extends GetxController {
  static ThemeController get instance =>
      GetInstance().putOrFind(() => ThemeController());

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
      final sysDark = WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark;
      themeId.value = sysDark ? 'dark' : 'light';
    }
  }

  /// يضبط الثيم من خارج الكنترولر (مثلاً من query param).
  void setTheme(String id) {
    if (id != 'light' && id != 'dark') return;
    themeId.value = id;
    _storage.write(_storageKey, id);
  }

  void toggle() => setTheme(isDarkMode ? 'light' : 'dark');

  bool get isDarkMode => themeId.value == 'dark';
  ThemeMode get themeMode =>
      isDarkMode ? ThemeMode.dark : ThemeMode.light;
}
