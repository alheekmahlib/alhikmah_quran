/// Web implementation using modern dart:js_interop (no deprecated dart:html).
/// يعمل داخل iframe: يقرأ query params، يحدّث الرابط، ويتواصل مع الـ parent
/// عبر window.postMessage لمزامنة الثيم/اللغة/الصفحة بين الـ iframe والموقع الأم.
library;

import 'dart:js_interop';

/// وصول موحّد لـ window object عبر globalContext (أكثر موثوقية من @JS external).
@JS('window')
external JSObject get _window;

/// extension type آمن للوصول لخصائص window المطلوبة فقط.
extension type _Window._(JSObject _) implements JSObject {
  external JSObject? get parent;
  external void postMessage(JSObject message, String targetOrigin);
  external void addEventListener(String type, JSFunction listener);
  external JSObject get location;
  external JSObject get history;
}

/// الخاصيات href/search/hash تعيش على window.location لا على window نفسه.
extension type _Location._(JSObject _) implements JSObject {
  external String get href;
  external String get search;
  external String get hash;
}

/// replaceState يعيش على window.history لا على window.
extension type _History._(JSObject _) implements JSObject {
  external void replaceState(JSAny? data, String title, String url);
}

class BrowserUrlImpl {
  /// يجمع query params من search و hash.
  /// hash يأخذ الأسبقية لـ Flutter web (الذي يستخدم routing مع #).
  static Map<String, String> get queryParameters {
    final params = <String, String>{};

    void parse(String q) {
      if (q.isEmpty) return;
      final clean = q.startsWith('?') ? q.substring(1) : q;
      for (final pair in clean.split('&')) {
        if (pair.isEmpty) continue;
        final idx = pair.indexOf('=');
        if (idx > 0) {
          params[Uri.decodeQueryComponent(pair.substring(0, idx))] =
              Uri.decodeQueryComponent(pair.substring(idx + 1));
        }
      }
    }

    try {
      final w = _window as _Window;
      final loc = w.location as _Location;
      // اقرأ hash أولًا (Flutter web يستخدم #/path?query=...)
      final hash = loc.hash;
      if (hash.isNotEmpty && hash.contains('?')) {
        final qIdx = hash.indexOf('?');
        parse(hash.substring(qIdx + 1));
      }
      // ثم search (?query=...)
      parse(loc.search);
    } catch (_) {
      // تجاهل الأخطاء (مثلاً cross-origin iframe restrictions)
    }

    return params;
  }

  /// يحدّث الرابط (replaceState) مع الحفاظ على path الحالي.
  static void replaceUrl(String pathWithQuery) {
    try {
      final w = _window as _Window;
      (w.history as _History).replaceState(null, '', pathWithQuery);
    } catch (_) {
      // تجاهل الأخطاء (مثلاً cross-origin restrictions)
    }
  }

  /// يرسل رسالة إلى الـ parent لمزامنة الحالة.
  /// type: 'quran:page' | 'quran:theme' | 'quran:lang' | 'quran:ready'
  /// الإرسال دائمًا إلى window.parent: خارج الـ iframe يساوي النافذة نفسها،
  /// وداخله هو نافذة الموقع الأم (Next.js) الذي يستمع لرسائل المزامنة.
  static void notifyParent(String type, [Map<String, dynamic>? payload]) {
    try {
      final map = <String, dynamic>{
        'type': type,
        if (payload != null) ...payload,
      };
      final jsObj = map.jsify() as JSObject;
      final parentWindow = (_window as _Window).parent;
      if (parentWindow != null) {
        (parentWindow as _Window).postMessage(jsObj, '*');
      } else {
        (_window as _Window).postMessage(jsObj, '*');
      }
    } catch (_) {}
  }

  /// يستمع لرسائل postMessage القادمة من الـ parent.
  static void onMessage(
      void Function(String type, Map<String, dynamic>? payload) handler) {
    try {
      final w = _window as _Window;

      void jsListener(JSObject event) {
        try {
          // event هنا هو MessageEvent؛ خاصية data تحوي الرسالة
          final data = _extractMessageData(event);
          if (data == null) return;

          final map = data is Map ? data : null;
          if (map == null) return;

          final type = map['type'];
          if (type is String) {
            final payload = <String, dynamic>{};
            map.forEach((k, v) {
              if (k != 'type' && k is String) payload[k] = v;
            });
            handler(type, payload.isEmpty ? null : payload);
          }
        } catch (_) {}
      }

      w.addEventListener('message', jsListener.toJS);
    } catch (_) {}
  }
}

/// يستخرج خاصية `data` من كائن MessageEvent بشكل آمن.
Object? _extractMessageData(JSObject event) {
  try {
    final darted = event.dartify();
    if (darted is Map && darted.containsKey('data')) {
      return darted['data'];
    }
  } catch (_) {}
  return null;
}
