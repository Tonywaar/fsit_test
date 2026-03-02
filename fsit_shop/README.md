# Future Solution Shop Test App

تطبيق متجر إلكتروني بسيط بـ Flutter يعرض منتجات من Fake Store API.

## ماذا يفعل التطبيق

- **الرئيسية:** عرض المنتجات، تصنيفات (مستخرجة من المنتجات)، بحث، وإضافة للسلة. زر عائم لإضافة منتج جديد.
- **تفاصيل المنتج:** اختيار الكمية وإضافة للسلة.
- **السلة:** عرض العناصر، تعديل الكميات، ملخص الطلب.
- **الإعدادات:** قائمة خيارات + سويتش لغة (عربي / إنجليزي).

**السلة محلية:** لأن Fake Store API لا توفر سلة مرتبطة بمستخدم، السلة تُخزَّن على الجهاز (Get Storage) وتُدار عبر `CartService` و `CartController`. ولكن عند اتمام الطلب يتم ارسال كافة المعلومات داخل السلة الى السيرفر على انها سلة جديدة

## التقنيات

Flutter، GetX (حالة + تنقل + ترجمة)، Dio، Get Storage، flutter_screenutil، Skeletonizer (تحميل)، خط Rubik.

## هيكل المشروع

- `lib/app/core/` — ثيم، ألوان، ترجمات، CartService، widgets مشتركة.
- `lib/app/data/` — DataService وثوابت الـ API ونماذج المنتج والسلة.
- `lib/app/modules/` — navigation، home، cart، settings (كل واحد: controller + view).
- `lib/app/routes/` — مسارات GetX.

## التشغيل

```bash
flutter pub get
flutter run
```