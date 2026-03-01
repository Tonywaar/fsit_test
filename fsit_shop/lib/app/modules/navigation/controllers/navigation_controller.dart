import 'package:fsit_shop/export.dart';

import '../../cart/views/cart_view.dart';
import '../../home/views/home_view.dart';
import '../../settings/views/settings_view.dart';

class NavigationController extends GetxController {
  final RxInt currentIndex = 0.obs;

  PageController pageController = PageController();
  final screens = [HomeView(), CartView(), SettingsView()];

  void changeTab(int index) {
    currentIndex(index);
    pageController.animateToPage(index, duration: Duration(milliseconds: 350), curve: Curves.easeInOut);
  }
}