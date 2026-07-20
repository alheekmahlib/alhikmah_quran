import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:quran_library/quran.dart';

import '../../../core/utils/helpers/browser_url.dart';

/// Controller لمزامنة رقم الصفحة الحالي مع:
/// 1) رابط المتصفح داخل الـ iframe (?page=...)
/// 2) الـ parent window عبر postMessage (لمزامنة URL موقع Next.js الأم)
class QuranScreenController extends GetxController {
  static QuranScreenController get instance =>
      GetInstance().putOrFind(() => QuranScreenController());

  Worker? _pageUrlSyncWorker;
  int? _initialPage; // رقم الصفحة من الرابط (1-based)
  int? _initialAyah; // رقم الآية الفريد من الرابط
  bool _applying = false;
  bool _deepLinkApplied = false;
  int _applyAttempts = 0;
  static const int _maxApplyAttempts = 60;

  @override
  void onInit() {
    super.onInit();
    QuranLibrary.quranCtrl.state.fontsSelected.value = 0;
    _parseDeepLink();
    _pageUrlSyncWorker = debounce<int>(
      QuranCtrl.instance.state.currentPageNumber,
      _onPageChanged,
      time: const Duration(milliseconds: 160),
    );
    _scheduleApply();
  }

  void _onPageChanged(int page) {
    if (page <= 0 || _applying) return;
    // حدّث الـ iframe URL
    BrowserUrl.replaceUrl('/quran?page=$page');
    // أخبر الـ parent بمزامنة URL الموقع الأم
    BrowserUrl.notifyParent('quran:page', {'page': page, 'path': '/quran?page=$page'});
  }

  void _parseDeepLink() {
    final params = BrowserUrl.queryParameters;
    final pageRaw = params['page'];
    final p = int.tryParse(pageRaw ?? '');
    if (p != null && p > 0) _initialPage = p.clamp(1, 700);
    final ayahRaw = params['ayah'];
    final a = int.tryParse(ayahRaw ?? '');
    if (a != null && a > 0) _initialAyah = a;
  }

  void _scheduleApply() {
    if (_initialPage == null && _initialAyah == null) return;
    _applying = true;
    void attempt() {
      if (_deepLinkApplied) return;
      _applyAttempts++;
      final current = QuranCtrl.instance.state.currentPageNumber.value;
      if (_initialPage != null && current != _initialPage) {
        try {
          QuranLibrary().jumpToPage(_initialPage!);
        } catch (_) {}
      }
      final after = QuranCtrl.instance.state.currentPageNumber.value;
      final pageOk = _initialPage == null || after == _initialPage;

      if (_initialAyah != null &&
          (pageOk || _applyAttempts >= _maxApplyAttempts)) {
        try {
          QuranLibrary.quranCtrl.toggleAyahSelection(_initialAyah!);
        } catch (_) {}
        _initialAyah = null;
      }

      if (pageOk || _applyAttempts >= _maxApplyAttempts) {
        _deepLinkApplied = true;
        _applying = false;
        // أبلغ الـ parent أن القرآن جاهز للتفاعل
        BrowserUrl.notifyParent('quran:ready');
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) => attempt());
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => attempt());
  }

  @override
  void onClose() {
    _pageUrlSyncWorker?.dispose();
    super.onClose();
  }
}
