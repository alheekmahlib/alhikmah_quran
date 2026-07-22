import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../presentation/screens/quran_page/quran.dart';
import '../controllers/quran_screen_controller.dart';

/// شاشة القرآن الكريم — تعرض [QuranHome] المنقولة من alquranalkareem (quran_library v4)
/// مع الحفاظ على عقد iframe (postMessage + query params) عبر [QuranScreenController].
///
/// تعمل داخل iframe مستقل ضمن موقع Next.js الأم.
class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تسجيل متحكم مزامنة URL/postMessage إن لم يكن مسجلاً.
    if (!Get.isRegistered<QuranScreenController>()) {
      Get.put(QuranScreenController());
    }
    return QuranHome();
  }
}
