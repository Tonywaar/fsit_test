import 'package:get_storage/get_storage.dart';

import 'app/core/localization/translations.dart';
import 'export.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();
  await initDependencies();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  runApp(
    ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => GetMaterialApp(
        title: "Application",
        debugShowCheckedModeBanner: false,
        //
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
        //
        themeMode: ThemeMode.light,
        theme: TAppTheme.lightTheme,
        darkTheme: TAppTheme.lightTheme,
        defaultTransition: Transition.leftToRight,
        //
        translations: AppTranslations(),
        locale: Locale(cache.read(CacheHelper.language) ?? 'ar'),
        fallbackLocale: const Locale('ar'),
        //
        builder: (context, child) {
          AppFunctions.setStatusBarStyle();
          return child ?? const SizedBox.shrink();
        },
      ),
    ),
  );
}