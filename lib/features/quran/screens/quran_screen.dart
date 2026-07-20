import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_library/quran_library.dart';

import '../../../features/theme/theme_controller.dart';
import '../controllers/quran_screen_controller.dart';

/// شاشة القرآن الكريم — مُهاجرة من الموقع الأصلي مع تكييف الثيم الجديد (ورقي دافئ + ذهبي).
/// تعمل داخل iframe مستقل.
class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<QuranScreenController>()) {
      Get.put(QuranScreenController());
    }
    final isDark = ThemeController.instance.isDarkMode;
    final scheme = Theme.of(context).colorScheme;

    // إخفاء شريط التحكم العلوي (الفهرس/الفواصل/البحث) لأنه يغطي المصحف داخل iframe.
    // isShowControl هو RxBool داخلي في QuranCtrl وليس معامل بُناء.
    QuranLibrary.quranCtrl.isShowControl.value = false;

    return Center(
      child: GetBuilder<QuranCtrl>(
        id: 'clearSelection',
        builder: (quranCtrl) => QuranLibraryScreen(
          parentContext: context,
          withPageView: true,
          useDefaultAppBar: false, // بدون AppBar لأننا داخل iframe
          isShowAudioSlider: true,
          showAyahBookmarkedIcon: false,
          isDark: isDark,
          appLanguageCode: Get.locale?.languageCode ?? 'ar',
          backgroundColor: scheme.surface,
          textColor: scheme.onSurface,
          ayahSelectedBackgroundColor: scheme.primary.withValues(alpha: .2),
          ayahIconColor: scheme.primary,
          surahInfoStyle:
              SurahInfoStyle.defaults(isDark: isDark, context: context).copyWith(
            ayahCount: 'aya_count'.tr,
            firstTabText: 'surahNames'.tr,
            secondTabText: 'aboutSurah'.tr,
            bottomSheetWidth: 500,
          ),
          ayahStyle:
              AyahAudioStyle.defaults(isDark: isDark, context: context).copyWith(
            dialogWidth: 300,
            readersTabText: 'readers'.tr,
          ),
          topBarStyle:
              QuranTopBarStyle.defaults(isDark: isDark, context: context).copyWith(
            showAudioButton: false,
            showFontsButton: false,
            tabIndexLabel: 'index'.tr,
            tabBookmarksLabel: 'bookmarks'.tr,
            tabSearchLabel: 'search'.tr,
          ),
          indexTabStyle:
              IndexTabStyle.defaults(isDark: isDark, context: context).copyWith(
            tabSurahsLabel: 'surahs'.tr,
            tabJozzLabel: 'juzz'.tr,
          ),
          searchTabStyle:
              SearchTabStyle.defaults(isDark: isDark, context: context).copyWith(
            searchHintText: 'search'.tr,
          ),
          bookmarksTabStyle:
              BookmarksTabStyle.defaults(isDark: isDark, context: context).copyWith(
            emptyStateText: 'no_bookmarks_yet'.tr,
            greenGroupText: 'greenBookmarks'.tr,
            yellowGroupText: 'yellowBookmarks'.tr,
            redGroupText: 'redBookmarks'.tr,
          ),
          ayahMenuStyle:
              AyahMenuStyle.defaults(isDark: isDark, context: context).copyWith(
            copySuccessMessage: 'ayah_copied'.tr,
            showPlayAllButton: false,
          ),
          tafsirStyle:
              TafsirStyle.defaults(isDark: isDark, context: context).copyWith(
            widthOfBottomSheet: 500,
            heightOfBottomSheet: MediaQuery.sizeOf(context).height * 0.9,
            changeTafsirDialogHeight: MediaQuery.sizeOf(context).height * 0.9,
            changeTafsirDialogWidth: 400,
            tafsirName: 'tafsir'.tr,
            translateName: 'translate'.tr,
            tafsirIsEmptyNote: 'tafsirIsEmptyNote'.tr,
            footnotesName: 'footnotes'.tr,
          ),
          topBottomQuranStyle:
              TopBottomQuranStyle.defaults(isDark: isDark, context: context).copyWith(
            hizbName: 'hizb'.tr,
            juzName: 'juz'.tr,
            sajdaName: 'sajda'.tr,
          ),
        ),
      ),
    );
  }
}
