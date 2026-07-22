import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

import '/presentation/controllers/general/general_controller.dart';
import '/presentation/controllers/theme_controller.dart';
import '/presentation/screens/quran_page/quran.dart';
import '/presentation/screens/quran_page/widgets/search/controller/quran_search_controller.dart';
import 'ayah_audio_share_service.dart';

final sl = GetIt.instance;

class ServicesLocator {
  // Future<void> _initPrefs() async =>
  // await SharedPreferences.getInstance().then((v) {
  //   sl.registerSingleton<SharedPreferences>(v);
  // });

  Future<void> init() async {
    // Controllers
    sl.registerLazySingleton<ThemeController>(
      () => Get.put<ThemeController>(ThemeController(), permanent: true),
    );

    sl.registerLazySingleton<GeneralController>(
      () => Get.put<GeneralController>(GeneralController(), permanent: true),
    );

    sl.registerSingleton<QuranController>(
      Get.put<QuranController>(QuranController(), permanent: true),
    );

    sl.registerLazySingleton<QuranSearchController>(
      () => Get.put<QuranSearchController>(
        QuranSearchController(),
        permanent: true,
      ),
    );

    sl.registerLazySingleton<ShareController>(
      () => Get.put<ShareController>(ShareController(), permanent: true),
    );

    sl.registerLazySingleton<AyahAudioShareService>(
      () => Get.put<AyahAudioShareService>(
        AyahAudioShareService(),
        permanent: true,
      ),
    );
  }
}
