import 'package:fsit_shop/export.dart';

import '../controllers/add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  AddProductView({super.key});

  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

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
        title: Text(
          TStrings.addNewProduct.tr,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: _formKey,
          child: Obx(() {
            if (controller.categories.isEmpty) {
              return Padding(
                padding: EdgeInsets.only(top: 40.h),
                child: const Center(child: CircularProgressIndicator()),
              );
            }
            return _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 16.h),
                  LabeledTextField(
                    label: TStrings.productImage.tr,
                    hint: TStrings.imageUrlHint.tr,
                    labelIcon: Icon(IconsaxPlusLinear.picture_frame, color: TColors.primary, size: 18.sp),
                    controller: _imageController,
                    maxLength: 500,
                    keyboardType: TextInputType.url,
                  ),

                  LabeledTextField(
                    label: TStrings.productName.tr,
                    hint: TStrings.enterProductName.tr,
                    labelIcon: Icon(IconsaxPlusLinear.box, color: TColors.primary, size: 18.sp),
                    controller: _titleController,
                    maxLength: 100,
                    validator: (v) => v == null || v.trim().isEmpty ? TStrings.required.tr : null,
                  ),

                  LabeledTextField(
                    label: TStrings.price.tr,
                    hint: '0.00',
                    labelIcon: Icon(IconsaxPlusLinear.money, color: TColors.primary, size: 18.sp),
                    controller: _priceController,
                    isNumber: true,
                    isLTR: true,
                    maxLength: 15,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return TStrings.required.tr;
                      if (double.tryParse(v) == null) return TStrings.invalidPrice.tr;
                      return null;
                    },
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(IconsaxPlusLinear.box, color: TColors.primary, size: 18.sp),
                          6.horizontalSpace,
                          Text(TStrings.category.tr, style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      _buildCategoryDropdown(context),
                    ],
                  ),

                  SizedBox(height: 16.h),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(IconsaxPlusLinear.message, color: TColors.primary, size: 18.sp),
                          6.horizontalSpace,
                          Text(TStrings.description.tr, style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 4,
                        maxLength: 500,
                        decoration: InputDecoration(
                          hintText: TStrings.enterDescription.tr,
                          counterText: '',
                          hintStyle: Theme.of(context).textTheme.bodyMedium,
                          errorStyle: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: TColors.redColor, fontSize: 12.sp),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty ? TStrings.required.tr : null,
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Obx(
                    () => CustomButton(
                      title: TStrings.addProduct.tr,
                      onTap: _submit,
                      isLoading: controller.submitLoading.value,
                      height: 56.h,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: TColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: TColors.greyColor.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _buildCategoryDropdown(BuildContext context) {
    return Obx(() {
      final cats = controller.categories;
      if (cats.isEmpty) return const SizedBox.shrink();
      final selected = controller.selectedCategory.value ?? cats.first;
      return DropdownButtonFormField<String>(
        //ignore: deprecated_member_use
        value: cats.contains(selected) ? selected : cats.first,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
        ),
        dropdownColor: Colors.white,
        items: cats.map((c) => DropdownMenuItem<String>(value: c, child: Text(c))).toList(),
        onChanged: controller.setCategory,
      );
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final title = _titleController.text.trim();
    final price = num.tryParse(_priceController.text.trim()) ?? 0;
    final description = _descriptionController.text.trim();
    final image = _imageController.text.trim();
    final category =
        controller.selectedCategory.value ??
        (controller.categories.isNotEmpty ? controller.categories.first : 'electronics');
    final ok = await controller.submitProduct(
      title: title,
      price: price,
      description: description,
      category: category,
      image: image.isNotEmpty ? image : 'https://via.placeholder.com/300',
    );
    if (ok && Get.isSnackbarOpen != true) {
      Get.snackbar(TStrings.ok.tr, TStrings.productAdded.tr);
      Get.back();
    } else if (!ok && Get.isSnackbarOpen != true) {
      Get.snackbar(TStrings.ok.tr, TStrings.productAddFailed.tr);
    }
  }
}