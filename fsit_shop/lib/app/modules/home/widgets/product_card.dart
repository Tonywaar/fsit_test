import 'package:fsit_shop/app/modules/home/controllers/home_controller.dart';

import '../../../../export.dart';
import '../../../data/models/product_model.dart';
import '../../cart/controllers/cart_controller.dart';

class ProductCard extends GetView<HomeController> {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    return Material(
      color: TColors.whiteColor,
      borderRadius: BorderRadius.circular(16.r),
      elevation: 5,
      shadowColor: TColors.greyColor.withValues(alpha: 0.15),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product.id),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 3, child: NetworkMedia(product.image ?? '', isCover: false)),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500, color: TColors.textPrimary),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${product.price?.toStringAsFixed(2) ?? '0'}',
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: TColors.primary),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (product.id != null) cartController.addProduct(product, quantity: 1);
                        },
                        child: Container(
                          padding: EdgeInsets.all(6.w),
                          decoration: BoxDecoration(
                            color: TColors.primary,
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: [TColors.boxShadow(color: TColors.primary)],
                          ),
                          child: Icon(Icons.add, size: 18.sp, color: TColors.whiteColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}