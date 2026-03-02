import 'package:fsit_shop/app/modules/home/controllers/home_controller.dart';
import 'package:fsit_shop/app/modules/home/widgets/rating_star.dart';

import '../../../../export.dart';
import '../../../data/models/product_model.dart';
import '../../cart/controllers/cart_controller.dart';

class ProductCard extends GetView<HomeController> {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    return CustomCard(
      padding: 2.r,
      child: InkWell(
        onTap: () => Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product.id),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                alignment: AlignmentGeometry.center,
                children: [
                  NetworkMedia(product.image ?? '', isCover: false),
                  Positioned(top: 5, left: 5, child: RatingStar(value: (product.rating?.rate ?? 0) / 5)),
                ],
              ),
            ),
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
                  8.verticalSpace,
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
                            gradient: TColors.gradient,
                            shape: BoxShape.circle,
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