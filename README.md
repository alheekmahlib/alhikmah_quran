# 📖 alheekmahlib_quran

قسم القرآن الكريم والصوتيات — **مشروع Flutter Web مصغّر** يُضمَّن داخل موقع Next.js الأم عبر `<iframe>`.

جزء من إعادة بناء موقع **مكتبة الحكمة** (المرحلة ١ من خطة التنفيذ).

---

## 🎯 الغرض

تقديم كامل مزايا مكتبة `quran_library` (القراءة، التفسير، الترجمة، العلامات المرجعية، المرتلون، الصوتيات) مع الحفاظ على أداء وSEO موقع Next.js الأم.

- **الموقع الأم**: `alheekmahlib-website` (Next.js) — كل الأقسام ما عدا القرآن
- **هذا المشروع**: `alheekmahlib_quran` (Flutter Web) — قسم القرآن والصوت فقط

---

## 🚀 التشغيل

```bash
# تثبيت الـ dependencies
flutter pub get

# تشغيل في وضع التطوير
flutter run -d chrome

# بناء نسخة الإنتاج
flutter build web --release

# خدمة نسخة الإنتاج محليًا
python3 -m http.server 8080 --directory build/web
```

---

## 🌐 الاستخدام داخل iframe (من موقع Next.js)

### 1. قسم القرآن (مع صفحة محددة)
```html
<iframe
  src="https://quran.alheekmahlib.com/?view=quran&page=123&ayah=4567&theme=light&lang=ar"
  style="width:100%;height:100vh;border:0;"
  allow="autoplay; fullscreen"
></iframe>
```

### 2. قسم الصوتيات
```html
<iframe
  src="https://quran.alheekmahlib.com/?view=sound&theme=dark&lang=ar"
  style="width:100%;height:100vh;border:0;"
></iframe>
```

### 3. التواصل مع الـ iframe (postMessage API)

**من Next.js → iframe (تحكّم):**
```js
// تغيير الثيم
iframe.contentWindow.postMessage({ type: 'theme:set', mode: 'dark' }, '*');
// تغيير اللغة
iframe.contentWindow.postMessage({ type: 'lang:set', lang: 'en' }, '*');
```

**من iframe → Next.js (إشعارات):**
```js
window.addEventListener('message', (event) => {
  const { type, ...payload } = event.data;
  switch (type) {
    case 'quran:page':
      // مزامنة URL الموقع الأم: /quran?page=123
      console.log('الصفحة الحالية:', payload.page);
      break;
    case 'quran:ready':
      console.log('القرآن جاهز للتفاعل');
      break;
  }
});
```

---

## 📋 Query Parameters المدعومة

| المعامل | القيم | الوصف |
|---------|-------|-------|
| `view` | `quran` \| `sound` | يحدد الشاشة (افتراضي: `quran`) |
| `page` | `1` - `604` | رقم الصفحة القرآنية (1-based) |
| `ayah` | رقم الآية الفريد | يُظلّل آية محددة |
| `theme` | `light` \| `dark` | يضبط الثيم الابتدائي |
| `lang` | `ar` \| `en` \| `es` \| `tr` \| ... | اللغة (١٠ لغات) |

---

## 🎨 لوحة الألوان (ورقي دافئ + بني + ذهبي)

مطابقة للتصميم المعتمد (`design_samples/11-final-warm-parchment.html`):

| الدور | فاتح | داكن |
|------|------|------|
| الخلفية | `#FBF7EE` | `#1A1410` |
| السطح | `#FFFEF8` | `#241C14` |
| النص | `#2A1F12` | `#F5EBD6` |
| الذهبي | `#C9962B` | `#E0B341` |
| البني | `#8B6F47` | `#8B6F47` |

---

## 📁 بنية المشروع

```
lib/
├── main.dart                              # نقطة الدخول + تهيئة postMessage
├── my_app.dart                            # GetMaterialApp + routing
├── core/
│   ├── themes/app_themes.dart             # ثيمات ورقي/بني/ذهبي
│   └── utils/
│       ├── quran_translations.dart        # ترجمات ١٠ لغات (مدمجة)
│       └── helpers/
│           ├── browser_url.dart           # واجهة موحّدة
│           ├── browser_url_web.dart       # تنفيذ dart:js_interop
│           └── browser_url_stub.dart      # تنفيذ non-web
└── features/
    ├── theme/theme_controller.dart        # إدارة الثيم
    ├── quran/
    │   ├── screens/quran_screen.dart      # QuranLibraryScreen
    │   └── controllers/quran_screen_controller.dart  # مزامنة URL
    └── sound/screens/quran_sound_screen.dart  # SurahAudioScreen
```

---

## ✅ الحالة

- [x] بنية المشروع منشأة
- [x] assets منقولة (quran.json, translate/, fonts, svg)
- [x] ثيمات (ورقي/بني/ذهبي) مطبّقة
- [x] QuranLibraryScreen مُهاجرة بالكامل
- [x] SurahAudioScreen مُهاجرة
- [x] URL routing + مزامنة مع parent
- [x] postMessage API للتواصل مع Next.js
- [x] ١٠ لغات مدمجة
- [x] `flutter analyze` — لا أخطاء
- [x] `flutter build web --release` — نجح (main.dart.js = 3.5MB)

## ⏭️ الخطوة التالية
المرحلة ٢: تأسيس موقع Next.js الأم وتطبيق التصميم المعتمد.
