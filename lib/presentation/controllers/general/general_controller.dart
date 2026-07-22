import 'dart:async';

import 'package:get/get.dart';

import 'general_state.dart';

/// GeneralController — مُبسّط لصفحة القرآن فقط.
/// يدير إظهار/إخفاء أزرار التحكم وودجة الصوت المؤقتة.
class GeneralController extends GetxController {
  static GeneralController get instance =>
      GetInstance().putOrFind(() => GeneralController());

  GeneralState state = GeneralState();

  Timer? _audioWidgetTimer;

  @override
  void onClose() {
    _audioWidgetTimer?.cancel();
    _audioWidgetTimer = null;
    super.onClose();
  }

  /// يُظهر ودجة الصوت لمدة قصيرة ثم يُخفيها تلقائياً.
  void showAudioWidgetFor([Duration duration = const Duration(seconds: 2)]) {
    state.showAudioWidgetTemporarily.value = true;
    _audioWidgetTimer?.cancel();
    _audioWidgetTimer = Timer(duration, () {
      state.showAudioWidgetTemporarily.value = false;
      update(['showControl']);
    });
    update(['showControl']);
  }
}
