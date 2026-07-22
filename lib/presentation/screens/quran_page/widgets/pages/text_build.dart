part of '../../quran.dart';

class TextBuild extends StatelessWidget {
  TextBuild({super.key});

  final audioCtrl = AudioCtrl.instance;
  final quranCtrl = QuranController.instance;
  final themeCtrl = ThemeController.instance;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GetBuilder<QuranController>(
        id: 'clearSelection',
        builder: (quranCtrl) => QuranLibraryScreen(
          parentContext: context,
          withPageView: true,
          isShowTabBar: false,
          isFontsLocal: false,
          useDefaultAppBar: false,
          isShowAudioSlider: false,
          isShowDisplayModeBar: false,
          enableWordSelection: false,
          showAyahBookmarkedIcon: false,
          isDark: themeCtrl.isDarkMode,
          bookmarkList: const [],
          backgroundColor: Colors.transparent,
          appLanguageCode: Get.locale!.languageCode,
          onPagePress: () => quranCtrl.clearSelection(),
          textColor: Get.theme.colorScheme.inversePrimary,
          ayahIconColor: Get.theme.colorScheme.inverseSurface,
          ayahSelectedBackgroundColor: Get.theme.highlightColor,
          bookmarksColor: const Color(0xffCD9974).withValues(alpha: .4),
          isAyahBookmarked: (_) => false,
          onSurahBannerPress: (surah) =>
              surahInfoBottomSheet(context, surah.number - 1),
          topBottomQuranStyle:
              TopBottomQuranStyle.defaults(
                isDark: themeCtrl.isDarkMode,
                context: context,
              ).copyWith(
                juzName: 'juz'.tr,
                sajdaName: 'sajda'.tr,
                hizbName: 'hizb'.tr,
              ),
          onAyahLongPress: (details, ayah) {
            final surah = QuranLibrary().getCurrentSurahDataByAyah(ayah: ayah);
            AyahMenuHelper.show(
              context,
              surah: surah,
              ayah: ayah,
              pageIndex: ayah.page - 1,
            );
            log('ayahUQNumber: ${ayah.ayahUQNumber}');
          },
          tafsirStyle: quranCtrl.tafsirStyle,
          ayahTafsirInlineStyle: quranCtrl.ayahTafsirInlineStyle,
          autoScrollStyle: quranCtrl.autoScrollStyle,
        ),
      ),
    );
  }
}
