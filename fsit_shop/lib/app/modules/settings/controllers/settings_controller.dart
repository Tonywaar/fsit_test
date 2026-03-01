import 'package:fsit_shop/export.dart';

class SettingsController extends GetxController {
  static const String _langAr = 'ar';
  static const String _langEn = 'en';

  RxBool get isArabic => ((cache.read(CacheHelper.language) ?? _langAr) == _langAr).obs;

  void toggleLanguage(bool useArabic) {
    final lang = useArabic ? _langAr : _langEn;
    cache.write(CacheHelper.language, lang);
    Get.updateLocale(Locale(lang));
  }
}