import 'dart:ui';

import 'package:fsit_shop/export.dart';

import '../../cart/controllers/cart_controller.dart';
import '../controllers/navigation_controller.dart';

class NavigationView extends GetView<NavigationController> {
  const NavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: controller.pageController,
        onPageChanged: (value) {
          controller.currentIndex.value = value;
        },
        children: controller.screens,
      ),
      bottomNavigationBar: Obx(() {
        final index = controller.currentIndex.value;
        final cartCount = Get.find<CartController>().itemsCount;
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              height: 80,
              color: TColors.whiteColor.withValues(alpha: .75),
              padding: const EdgeInsets.all(8.0),
              child: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: controller.changeTab,
                indicatorColor: TColors.primary.withValues(alpha: 0.2),
                backgroundColor: Colors.transparent,
                height: 60,
                destinations: [
                  NavigationDestination(
                    icon: Icon(IconsaxPlusLinear.home_2),
                    selectedIcon: const Icon(IconsaxPlusBold.home_2, color: TColors.primary),
                    label: TStrings.home.tr,
                  ),
                  NavigationDestination(
                    icon: Badge(
                      isLabelVisible: cartCount > 0,
                      backgroundColor: TColors.primary,
                      label: cartCount > 0 ? Text('$cartCount', style: TextStyle(fontSize: 10.sp)) : null,
                      child: const Icon(IconsaxPlusLinear.shopping_cart),
                    ),
                    selectedIcon: const Icon(IconsaxPlusBold.shopping_cart, color: TColors.primary),
                    label: TStrings.cart.tr,
                  ),
                  NavigationDestination(
                    icon: const Icon(IconsaxPlusLinear.setting_2),
                    selectedIcon: const Icon(IconsaxPlusBold.setting_2, color: TColors.primary),
                    label: TStrings.settings.tr,
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}