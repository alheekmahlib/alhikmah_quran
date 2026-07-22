import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'core/themes/app_themes.dart';
import 'core/utils/helpers/browser_url.dart';
import 'core/utils/quran_translations.dart';
import 'features/quran/screens/quran_screen.dart';
import 'features/sound/screens/quran_sound_screen.dart';
import 'presentation/controllers/theme_controller.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeController.instance;

    // ScreenUtilInit ضروري لأن صفحة القرآن المنقولة تستخدم امتدادات .h/.w/.sp
    // (flutter_screenutil) في كل مكان — بدونها يرمي LateInitializationError.
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => Obx(() => GetMaterialApp(
          title: 'مكتبة الحكمة · القرآن الكريم',
          debugShowCheckedModeBanner: false,
          theme: AppThemes.light,
          darkTheme: AppThemes.dark,
          themeMode: theme.themeMode,
          translations: QuranTranslations(),
          locale: Locale(_activeLocale),
          fallbackLocale: const Locale('ar'),
          builder: BotToastInit(),
          initialRoute: _initialRoute(),
          getPages: [
            GetPage(
              name: '/',
              page: () => const QuranScreen(),
              transition: Transition.noTransition,
            ),
            GetPage(
              name: '/quran',
              page: () => const QuranScreen(),
              transition: Transition.noTransition,
            ),
            GetPage(
              name: '/sound',
              page: () => const QuranSoundScreen(),
              transition: Transition.noTransition,
            ),
          ],
        )),
    );
  }

  /// يحدد المسار الابتدائي من query param ?view=quran|sound.
  String _initialRoute() {
    final params = BrowserUrl.queryParameters;
    final view = params['view'];
    if (view == 'sound') return '/sound';
    return '/quran';
  }
}

/// اللغة المكتشفة — تُضبط مرة واحدة في main.dart قبل runApp.
late final String _activeLocale;

/// يُستدعى من main.dart لضبط اللغة قبل بناء الواجهة.
void setActiveLocale(String locale) {
  _activeLocale = locale;
}
