import 'package:get/get.dart';

import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/home/bindings/add_product_binding.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/bindings/product_details_binding.dart';
import '../modules/home/views/add_product_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/views/product_details_view.dart';
import '../modules/navigation/bindings/navigation_binding.dart';
import '../modules/navigation/views/navigation_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.NAVIGATION;

  static final routes = [
    GetPage(name: _Paths.HOME, page: () => const HomeView(), binding: HomeBinding()),
    GetPage(name: _Paths.NAVIGATION, page: () => const NavigationView(), binding: NavigationBinding()),
    GetPage(name: _Paths.CART, page: () => const CartView(), binding: CartBinding()),
    GetPage(name: _Paths.SETTINGS, page: () => const SettingsView(), binding: SettingsBinding()),
    GetPage(name: _Paths.PRODUCT_DETAILS, page: () => ProductDetailsView(), binding: ProductDetailsBinding()),
    GetPage(name: _Paths.ADD_PRODUCT, page: () => AddProductView(), binding: AddProductBinding()),
  ];
}