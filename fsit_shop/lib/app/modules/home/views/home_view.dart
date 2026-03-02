import 'dart:ui';

import 'package:fsit_shop/export.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../controllers/home_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/skeleton_product_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.bgColor,
      floatingActionButton: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 80),
          child: IconButton(
            onPressed: () => Get.toNamed(Routes.ADD_PRODUCT),
            tooltip: TStrings.addProduct.tr,
            icon: Container(
              padding: EdgeInsets.all(18.r),
              decoration: BoxDecoration(
                color: Colors.red,
                gradient: TColors.gradient,
                shape: BoxShape.circle,
                boxShadow: [TColors.boxShadow(color: TColors.primary)],
              ),
              child: Icon(Icons.add, color: TColors.whiteColor),
            ),
          ),
        ),
      ),

      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () => controller.loadProducts(),
            backgroundColor: TColors.bgColor,
            color: TColors.primary,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _buildAppBar(context, noText: true)),
                SliverToBoxAdapter(child: _buildSearchField(context)),

                SliverToBoxAdapter(
                  child: Obx(() {
                    if (controller.productsLoading.value) {
                      return Skeletonizer(enabled: true, child: _buildCategoriesSkeleton(context));
                    }
                    return _buildCategories(context);
                  }),
                ),
                SliverPadding(
                  padding: EdgeInsets.all(16.w),
                  sliver: Obx(() {
                    controller.searchQuery.value;
                    if (controller.productsLoading.value) {
                      return SliverToBoxAdapter(
                        child: Skeletonizer(enabled: true, child: _buildProductsGridSkeleton(context)),
                      );
                    }
                    final list = controller.filteredProducts;
                    if (list.isEmpty) {
                      return SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.only(top: 40.h),
                          child: Center(
                            child: Text(
                              TStrings.noProducts.tr,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: TColors.textGrey),
                            ),
                          ),
                        ),
                      );
                    }
                    return SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12.h,
                        crossAxisSpacing: 12.w,
                        childAspectRatio: 0.72,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (_, i) => ProductCard(product: list[i]),
                        childCount: list.length,
                      ),
                    );
                  }),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 200)),
              ],
            ),
          ),

          _buildAppBar(context),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, {bool noText = false}) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          color: TColors.whiteColor.withValues(alpha: .5),
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ).copyWith(top: MediaQuery.of(context).viewPadding.top + 10, bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                TStrings.appName.tr,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: noText ? Colors.transparent : TColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Container(
      color: TColors.whiteColor,
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
      child: TextField(
        onChanged: controller.setSearchQuery,
        decoration: InputDecoration(
          hintText: TStrings.searchHint.tr,
          hintStyle: TextStyle(color: TColors.textGrey, height: 2),
          prefixIcon: Icon(IconsaxPlusLinear.search_status, size: 22.sp, color: TColors.greyColor),
          filled: true,
          fillColor: TColors.bgColor,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        ),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: TColors.textPrimary),
      ),
    );
  }

  Widget _buildCategoriesSkeleton(BuildContext context) {
    return Container(
      color: TColors.whiteColor,
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 8.h),
      height: 48.h,
      child: Row(
        children: List.generate(
          5,
          (_) => Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Container(
              width: 72.w,
              height: 36.h,
              decoration: BoxDecoration(
                color: TColors.greyColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Center(
                child: Text(
                  'Category',
                  style: TextStyle(fontSize: 12.sp, color: Colors.transparent),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    return Container(
      color: TColors.whiteColor,
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 8.h),
      height: 48.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        separatorBuilder: (_, _) => 8.horizontalSpace,
        itemBuilder: (_, i) {
          final cat = controller.categories[i];
          return Obx(() {
            final selected = controller.selectedCategory.value == cat;
            return Material(
              color: selected ? TColors.primary : TColors.greyColor.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(24.r),
              child: InkWell(
                onTap: () => controller.selectCategory(cat),
                borderRadius: BorderRadius.circular(24.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: Center(
                    child: Text(
                      cat.tr,
                      style: TextStyle(fontSize: 14.sp, color: selected ? TColors.whiteColor : TColors.textSecondary),
                    ),
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildProductsGridSkeleton(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 0.72,
      ),
      itemCount: 6,
      itemBuilder: (_, _) => SkeletonProductCard(),
    );
  }
}