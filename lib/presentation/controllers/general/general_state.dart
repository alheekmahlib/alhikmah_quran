import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:alheekmahlib_quran/core/services/expansion_tile_manager.dart';

/// حالة GeneralController — مُبسّطة لمتطلبات صفحة القرآن فقط
/// (الأصل في alquranalkareem يحوي حالة لشاشات Home/Adhkar/Books/Audio غير الموجودة هنا).
class GeneralState {
  final box = GetStorage();

  /// إظهار/إخفاء أزرار التحكم العلوية والسفلية فوق المصحف.
  RxBool isShowControl = true.obs;

  /// إظهار ودجة الصوت مؤقتاً عند بدء التشغيل.
  RxBool showAudioWidgetTemporarily = false.obs;

  /// مدير حالة ExpansionTile (لمشاركة حالة الفتح/الإغلاق عبر الشاشة).
  final expansionManager = ExpansionTileManager();

  final ScrollController ayahListController = ScrollController();
  double ayahItemWidth = 30.0;
  RxInt screenSelectedValue = 0.obs;
  RxBool isUseEnglishNumbers = false.obs;
}
