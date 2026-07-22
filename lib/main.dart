import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quran_library/quran_library.dart';

import 'core/services/services_locator.dart';
import 'core/utils/constants/extensions/convert_number_extension.dart';
import 'core/utils/helpers/browser_url.dart';
import 'core/utils/quran_translations.dart';
import 'my_app.dart';
import 'presentation/controllers/theme_controller.dart';

/// قراءة الثيم من JS global (ضُبط في index.html قبل تحميل Flutter).
@JS('__QURAN_THEME__')
external String? get _jsTheme;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setActiveLocale(detectLocale());

  await GetStorage.init();

  await QuranLibrary.init(
    numberConverter: (text, {languageCode}) =>
        text.convertNumbersToCurrentLang(),
  );
  QuranLibrary.initWordAudio();

  // ReadersConstants.customAyahReaders = ayahReaderInfo;
  // ReadersConstants.customSurahReaders = surahReaderInfo;

  await ServicesLocator().init();

  QuranLibrary().setFontsSelected = 1;

  // ★ اقرأ الثيم من JS global (محفوظ قبل أن يحذفه Flutter bootstrap)
  // fallback: BrowserUrl.queryParameters لو فشل JS global
  String? themeParam;
  try {
    themeParam = _jsTheme;
  } catch (_) {}
  themeParam ??= BrowserUrl.queryParameters['theme'];

  ThemeController.instance.init();
  if (themeParam == 'light' || themeParam == 'dark') {
    ThemeController.instance.setTheme(themeParam!);
  }

  BrowserUrl.onMessage(_handleParentMessage);

  runApp(const MyApp());
}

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
