// اختبار بسيط للتأكد من أن QuranTranslations يحتوي على اللغات الأساسية.
import 'package:alheekmahlib_quran/core/utils/quran_translations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('QuranTranslations يحتوي على العربية والإنجليزية', () {
    final translations = QuranTranslations();
    expect(translations.keys.containsKey('ar'), isTrue);
    expect(translations.keys.containsKey('en'), isTrue);
    expect(translations.keys['ar']!['search'], 'البحث');
    expect(translations.keys['en']!['search'], 'Search');
  });

  test('QuranTranslations يدعم ١٠ لغات', () {
    final translations = QuranTranslations();
    expect(translations.keys.length, greaterThanOrEqualTo(10));
  });
}
