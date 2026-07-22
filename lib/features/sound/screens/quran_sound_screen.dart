import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_library/quran_library.dart';

import '../../../presentation/controllers/theme_controller.dart';

/// شاشة الصوتيات — مُهاجرة من الموقع الأصلي.
/// تعرض SurahAudioScreen داخل iframe مستقل.
class QuranSoundScreen extends StatelessWidget {
  const QuranSoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SurahAudioScreen(
      style: SurahAudioStyle.defaults(
        isDark: ThemeController.instance.isDarkMode,
        context: context,
      ).copyWith(
        withAppBar: false,
        ayahSingularText: 'ayah'.tr,
        ayahPluralText: 'ayahs'.tr,
        lastListenText: 'last_listen'.tr,
      ),
    );
  }
}
