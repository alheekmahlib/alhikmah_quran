import 'browser_url_stub.dart'
    if (dart.library.js_interop) 'browser_url_web.dart';

/// واجهة موحّدة للتعامل مع رابط المتصفح وحالة الثيم في الـ parent (via postMessage).
/// تعمل على الويب عبر package:web، وعلى غير الويب ترجع قيمًا افتراضية.
abstract class BrowserUrl {
  /// يقرأ query params من URL الحالي (?page=...&ayah=...&theme=...&lang=...).
  static Map<String, String> get queryParameters => BrowserUrlImpl.queryParameters;

  /// يحدّث رابط المتصفح دون إعادة تحميل الصفحة (replaceState).
  static void replaceUrl(String pathWithQuery) =>
      BrowserUrlImpl.replaceUrl(pathWithQuery);

  /// يرسل رسالة postMessage إلى الـ parent window (لمزامنة URL الموقع الأم).
  static void notifyParent(String type, [Map<String, dynamic>? payload]) =>
      BrowserUrlImpl.notifyParent(type, payload);

  /// يستمع لرسائل postMessage قادمة من الـ parent (لتغيير الثيم/اللغة).
  static void onMessage(void Function(String type, Map<String, dynamic>? payload) handler) =>
      BrowserUrlImpl.onMessage(handler);
}
