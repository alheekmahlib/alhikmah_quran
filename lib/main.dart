import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quran_library/quran.dart';

import 'core/utils/helpers/browser_url.dart';
import 'core/utils/quran_translations.dart';
import 'features/theme/theme_controller.dart';
import 'my_app.dart';

/// نقطة دخول مشروع القرآن المصغّر (alheekmahlib_quran).
/// يعمل كـ micro-frontend يُضمَّن داخل موقع Next.js الأم عبر <iframe>.
///
/// روابط الاستخدام:
///   /quran?page=123&ayah=4567  → صفحة قرآن محددة مع تظليل آية
///   /sound                     → شاشة الصوتيات
///   ?theme=dark&lang=ar        → تخصيص الثيم واللغة من الـ parent
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // اكتشاف اللغة وضبطها مرة واحدة قبل runApp (تجنّب استدعاء JS في كل build).
  setActiveLocale(detectLocale());

  // تهيئة GetStorage لحفظ الثيم والإعدادات محليًا
  await GetStorage.init();

  // تهيئة مكتبة القرآن
  await QuranLibrary.init();
  QuranLibrary().setFontsSelected = 1; // خط Hafs

  // تهيئة الـ Theme Controller
  ThemeController.instance.init();

  // الاستماع لرسائل الـ parent (لتغيير الثيم/اللغة من الموقع الأم)
  BrowserUrl.onMessage(_handleParentMessage);

  runApp(const MyApp());
}

/// يعالج الرسائل القادمة من الموقع الأم عبر postMessage.
void _handleParentMessage(String type, Map<String, dynamic>? payload) {
  switch (type) {
    case 'theme:set':
      final mode = payload?['mode'];
      if (mode == 'light' || mode == 'dark') {
        ThemeController.instance.setTheme(mode as String);
      }
      break;
    case 'lang:set':
      final lang = payload?['lang'];
      if (lang is String) {
        Get.updateLocale(Locale(lang));
      }
      break;
  }
}
