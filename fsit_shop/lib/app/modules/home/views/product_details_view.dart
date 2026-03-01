import 'package:fsit_shop/app/data/models/product_model.dart';
import 'package:fsit_shop/export.dart';

import '../controllers/product_details_controller.dart';
import '../widgets/rating_star.dart';

class ProductDetailsView extends GetView<ProductDetailsController> {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.bgColor,
      appBar: AppBar(
        backgroundColor: TColors.whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 28.sp),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        final state = controller.productState.value;
        if (state == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is DataFailed<ProductModel>) {
          return Center(child: Text(TStrings.productLoadFailed.tr, style: Theme.of(context).textTheme.bodyLarge));
        }
        final product = (state as DataSuccess<ProductModel>).data!;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(aspectRatio: 1, child: NetworkMedia(product.image ?? '', isCover: false)),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: TColors.whiteColor,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: TColors.greyColor.withValues(alpha: 0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.title ?? '',
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: TColors.textPrimary),
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                '\$${product.price?.toStringAsFixed(2) ?? '0'}',
                                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: TColors.primary),
                              ).expanded(),
                              RatingStar(value: (product.rating?.rate ?? 0) / 5),
                              SizedBox(width: 5),
                              Text("${product.rating?.rate.toString() ?? ""} (${product.rating?.count})"),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            product.description ?? '',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(color: TColors.textGrey, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: TColors.whiteColor,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: TColors.greyColor.withValues(alpha: 0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Material(
                                color: TColors.greyColor.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(14.r),
                                child: Row(
                                  children: [
                                    Obx(
                                      () => IconButton(
                                        onPressed: controller.quantity.value > 1 ? controller.decrementQuantity : null,
                                        style: IconButton.styleFrom(backgroundColor: TColors.whiteColor),
                                        icon: Icon(Icons.remove, size: 22.sp),
                                      ),
                                    ),
                                    SizedBox(width: 16.w),
                                    Obx(
                                      () => Text(
                                        '${controller.quantity.value}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    SizedBox(width: 16.w),
                                    IconButton(
                                      onPressed: controller.incrementQuantity,
                                      style: IconButton.styleFrom(backgroundColor: TColors.whiteColor),
                                      icon: Icon(Icons.add, size: 22.sp),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),
                              CustomButton(
                                title:
                                    "${TStrings.addToCart.tr} (\$ ${(controller.quantity.value * (product.price ?? 0)).toStringAsFixed(2)})",
                                onTap: () => controller.addToCartAndGo(product),
                                height: 56.h,
                              ).expanded(),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}