import 'package:fsit_shop/app/data/models/cart_item_model.dart';
import 'package:fsit_shop/export.dart';

import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.bgColor,
      appBar: AppBar(
        backgroundColor: TColors.whiteColor,
        elevation: 0,
        title: Text(
          TStrings.shoppingCart.tr,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: TColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        final items = controller.items;
        if (items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 80.sp, color: TColors.greyColor),
                SizedBox(height: 16.h),
                Text(
                  TStrings.cartEmpty.tr,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: TColors.textGrey),
                ),
              ],
            ),
          );
        }
        return SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ...items.map((item) => _CartItemTile(item: item)),
              SizedBox(height: 16.h),
              _OrderSummary(),
            ],
          ),
        );
      }),
    );
  }
}

class _CartItemTile extends GetView<CartController> {
  final CartItemModel item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final p = item.product;
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: TColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: TColors.greyColor.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: SizedBox(width: 80.w, height: 80.w, child: NetworkMedia(p.image ?? '', isCover: false)),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        p.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  '\$${p.price?.toStringAsFixed(2) ?? '0'}',
                  style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: TColors.primary),
                ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Spacer(),
                    GestureDetector(
                      onTap: () => controller.removeProduct(p.id!),

                      child: Container(
                        height: 35,
                        decoration: BoxDecoration(
                          color: TColors.primary.withValues(alpha: 0.25),
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(8),
                        child: Icon(IconsaxPlusLinear.trash, color: TColors.primary, size: 17),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      height: 35,
                      decoration: BoxDecoration(
                        color: TColors.greyColor.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(14.r),
                      ),

                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => controller.updateQuantity(p.id!, item.quantity - 1),
                            style: IconButton.styleFrom(minimumSize: Size(28.w, 28.w), padding: EdgeInsets.zero),
                            icon: Icon(Icons.remove, size: 17),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            child: Text('${item.quantity}', style: Theme.of(context).textTheme.titleSmall),
                          ),
                          IconButton(
                            onPressed: () => controller.updateQuantity(p.id!, item.quantity + 1),
                            style: IconButton.styleFrom(minimumSize: Size(28.w, 28.w), padding: EdgeInsets.zero),
                            icon: Icon(Icons.add, size: 17),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSummary extends GetView<CartController> {
  @override
  Widget build(BuildContext context) {
    final subtotal = controller.subtotal;
    final delivery = subtotal > 0 ? 10.0 : 0.0;
    final total = subtotal + delivery;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: TColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: TColors.greyColor.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            TStrings.orderSummary.tr,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12.h),
          _row(context, TStrings.subtotal.tr, subtotal),
          _row(context, TStrings.delivery.tr, delivery),
          Divider(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                TStrings.total.tr,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: TColors.primary),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          CustomButton(title: TStrings.checkout.tr, onTap: () {}),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, double value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: TColors.textGrey)),
          Text(
            '\$${value.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}