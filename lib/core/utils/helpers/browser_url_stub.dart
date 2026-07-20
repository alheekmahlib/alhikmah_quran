/// Stub implementation for non-web platforms.
class BrowserUrlImpl {
  static Map<String, String> get queryParameters => const {};

  static void replaceUrl(String pathWithQuery) {}

  static void notifyParent(String type, [Map<String, dynamic>? payload]) {}

  static void onMessage(
      void Function(String type, Map<String, dynamic>? payload) handler) {}
}
