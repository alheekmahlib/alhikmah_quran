// ترجمات مدمجة للمفاتيح التي يستخدمها قسم القرآن والصوت فقط.
// بدلًا من تحميل كل ملفات locales/ (١٠ لغات) للواجهة الكاملة،
// نكتفي بهذه القائمة المصغّرة لأن قسم القرآن داخل iframe لا يحتاج إلاها.
//
// اللغة تُختار تلقائيًا من query param ?lang= أو من لغة المتصفح.
import 'package:get/get.dart';

import 'helpers/browser_url.dart';

class QuranTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar': _ar,
        'en': _en,
        'es': _es,
        'tr': _tr,
        'ur': _ur,
        'id': _id,
        'ku': _ku,
        'so': _so,
        'tl': _tl,
        'be': _be,
      };
}

/// المفاتيح المشتركة المستخدمة في QuranLibraryScreen + SurahAudioScreen.
const Map<String, String> _ar = {
  'ayah': 'آية',
  'ayahs': 'آيات',
  'last_listen': 'آخر استماع',
  'readers': 'القراء',
  'index': 'الفهرس',
  'bookmarks': 'الفواصل',
  'search': 'البحث',
  'search_word': 'كلمة البحث',
  'surahs': 'السور',
  'juzz': 'الأجزاء',
  'no_bookmarks_yet': 'لا توجد فواصل بعد',
  'greenBookmarks': 'فواصل خضراء',
  'yellowBookmarks': 'فواصل صفراء',
  'redBookmarks': 'فواصل حمراء',
  'ayah_copied': 'تم نسخ الآية',
  'tafsir': 'التفسير',
  'translate': 'الترجمات',
  'tafsirIsEmptyNote': '\n\nتفسير هذه الآية في الأيات السابقة',
  'footnotes': 'الحاشية',
  'aya_count': 'عدد الايآت',
  'surahNames': 'أسماء السورة',
  'aboutSurah': 'عن السورة',
  'hizb': 'الحزب',
  'juz': 'الجزء',
  'sajda': 'سجدة',
  'appName': 'القرآن الكريم',
  'quran': 'القرآن الكريم',
  'quran_sorah': 'سورة القرآن',
  'recitations': 'القراءات',
  'page': 'صفحة',
  'pageCount': 'عدد الصفحات',
  'part': 'الجزء',
  'allJuz': 'كل الأجزاء',
  'nextJuz': 'الجزء التالي',
  'nextHizb': 'الحزب التالي',
  'copy': 'نسخ',
  'copyAyah': 'نسخ الآية',
  'copyTafseer': 'نسخ التفسير',
  'download': 'تحميل',
  'downloading': 'جارٍ التحميل',
  'eerab': 'الإعراب',
  'meaning': 'المعنى',
  'tajweed': 'التجويد',
  'changeTafsir': 'تغيير التفسير',
  'fromAyah': 'من آية',
  'shareRange': 'مشاركة مجموعة آيات',
  'lastSearch': 'آخر بحث',
  'noTafsirForThisAyah': 'لا يوجد تفسير لهذه الآية',
  'noInternet': 'لا يوجد اتصال بالإنترنت',
  'no_data': 'لا توجد بيانات',
  'load_error': 'خطأ في التحميل',
  'manager_ayah_downloads': 'إدارة تحميلات الآيات',
  'manual': 'يدوي',
  'readMore': 'قراءة المزيد',
  'readLess': 'قراءة أقل',
};

const Map<String, String> _en = {
  'ayah': 'Ayah',
  'ayahs': 'Ayahs',
  'last_listen': 'Last listen',
  'readers': 'Reciters',
  'index': 'Index',
  'bookmarks': 'Bookmarks',
  'search': 'Search',
  'search_word': 'Search word',
  'surahs': 'Surahs',
  'juzz': 'Juz',
  'no_bookmarks_yet': 'No bookmarks yet',
  'greenBookmarks': 'Green bookmarks',
  'yellowBookmarks': 'Yellow bookmarks',
  'redBookmarks': 'Red bookmarks',
  'ayah_copied': 'Ayah copied',
  'tafsir': 'Tafsir',
  'translate': 'Translations',
  'tafsirIsEmptyNote': '\n\nTafsir for this ayah is in the previous ayahs',
  'footnotes': 'Footnotes',
  'aya_count': 'Ayah count',
  'surahNames': 'Surah names',
  'aboutSurah': 'About surah',
  'hizb': 'Hizb',
  'juz': 'Juz',
  'sajda': 'Sajda',
  'appName': 'Al-Quran Al-Kareem',
  'quran': 'Quran',
  'quran_sorah': 'Surah',
  'recitations': 'Recitations',
  'page': 'Page',
  'pageCount': 'Page count',
  'part': 'Part',
  'allJuz': 'All Juz',
  'nextJuz': 'Next Juz',
  'nextHizb': 'Next Hizb',
  'copy': 'Copy',
  'copyAyah': 'Copy ayah',
  'copyTafseer': 'Copy tafsir',
  'download': 'Download',
  'downloading': 'Downloading',
  'eerab': 'Eerab',
  'meaning': 'Meaning',
  'tajweed': 'Tajweed',
  'changeTafsir': 'Change tafsir',
  'fromAyah': 'From ayah',
  'shareRange': 'Share ayah range',
  'lastSearch': 'Last search',
  'noTafsirForThisAyah': 'No tafsir for this ayah',
  'noInternet': 'No internet connection',
  'no_data': 'No data',
  'load_error': 'Load error',
  'manager_ayah_downloads': 'Manage ayah downloads',
  'manual': 'Manual',
  'readMore': 'Read more',
  'readLess': 'Read less',
};

const Map<String, String> _es = {
  'ayah': 'Aya',
  'ayahs': 'Ayas',
  'last_listen': 'Última escucha',
  'readers': 'Recitadores',
  'index': 'Índice',
  'bookmarks': 'Marcadores',
  'search': 'Buscar',
  'surahs': 'Azoras',
  'juzz': 'Yuz',
  'no_bookmarks_yet': 'Sin marcadores',
  'greenBookmarks': 'Verde',
  'yellowBookmarks': 'Amarillo',
  'redBookmarks': 'Rojo',
  'ayah_copied': 'Aya copiada',
  'tafsir': 'Tafsir',
  'translate': 'Traducciones',
  'tafsirIsEmptyNote': '\n\nTafsir en ayas anteriores',
  'footnotes': 'Notas',
  'aya_count': 'Número de ayas',
  'surahNames': 'Nombres',
  'aboutSurah': 'Sobre la azora',
  'hizb': 'Hizb',
  'juz': 'Yuz',
  'sajda': 'Sajda',
};

const Map<String, String> _tr = {
  'ayah': 'Ayet',
  'ayahs': 'Ayetler',
  'last_listen': 'Son dinleme',
  'readers': 'Okuyucular',
  'index': 'Dizin',
  'bookmarks': 'Yer imleri',
  'search': 'Ara',
  'surahs': 'Sureler',
  'juzz': 'Cüz',
  'no_bookmarks_yet': 'Yer imi yok',
  'greenBookmarks': 'Yeşil',
  'yellowBookmarks': 'Sarı',
  'redBookmarks': 'Kırmızı',
  'ayah_copied': 'Ayet kopyalandı',
  'tafsir': 'Tefsir',
  'translate': 'Çeviriler',
  'tafsirIsEmptyNote': '\n\nTefsir önceki ayetlerde',
  'footnotes': 'Dipnotlar',
  'aya_count': 'Ayet sayısı',
  'surahNames': 'Sure isimleri',
  'aboutSurah': 'Sure hakkında',
  'hizb': 'Hizb',
  'juz': 'Cüz',
  'sajda': 'Secde',
};

const Map<String, String> _ur = {
  'ayah': 'آیت',
  'ayahs': 'آیات',
  'last_listen': 'آخری سماعت',
  'readers': 'قاری',
  'index': 'فہرست',
  'bookmarks': 'نشانیاں',
  'search': 'تلاش',
  'surahs': 'سورتیں',
  'juzz': 'پارہ',
  'no_bookmarks_yet': 'کوئی نشانی نہیں',
  'greenBookmarks': 'سبز',
  'yellowBookmarks': 'پیلا',
  'redBookmarks': 'سرخ',
  'ayah_copied': 'آیت کاپی ہوگئی',
  'tafsir': 'تفسیر',
  'translate': 'تراجم',
  'tafsirIsEmptyNote': '\n\nتفسیر پچھلی آیات میں',
  'footnotes': 'حواشی',
  'aya_count': 'آیات کی تعداد',
  'surahNames': 'سورت کے نام',
  'aboutSurah': 'سورت کے بارے میں',
  'hizb': 'حزب',
  'juz': 'پارہ',
  'sajda': 'سجدہ',
};

const Map<String, String> _id = _en;
const Map<String, String> _ku = _en;
const Map<String, String> _so = _en;
const Map<String, String> _tl = _en;
const Map<String, String> _be = _en;

/// مخزّن اللغة المكتشفة (يُضبط مرة واحدة في main.dart قبل runApp).
String _detectedLocale = 'ar';

/// يضبط اللغة المكتشفة (يُستدعى من main.dart قبل runApp).
void setDetectedLocale(String locale) {
  _detectedLocale = locale;
}

/// يحدد اللغة الافتراضية من query param أو لغة المتصفح.
/// يُخزّن النتيجة ويستخدمها لاحقًا (تجنّب استدعاء JS في كل build).
String detectLocale() {
  try {
    final params = BrowserUrl.queryParameters;
    final lang = params['lang'];
    if (lang != null) {
      const supported = [
        'ar',
        'en',
        'es',
        'tr',
        'ur',
        'id',
        'ku',
        'so',
        'tl',
        'be'
      ];
      if (supported.contains(lang)) {
        _detectedLocale = lang;
        return lang;
      }
    }
  } catch (_) {
    // تجاهل الأخطاء أثناء الـ build المبكر
  }
  return _detectedLocale;
}
