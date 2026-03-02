import 'package:fsit_shop/export.dart';

import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.bgColor,
      appBar: AppBar(
        backgroundColor: TColors.whiteColor,
        elevation: 0,

        title: Text(
          TStrings.settings.tr,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: TColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [_buildOptionsList(context)]),
      ),
    );
  }

  Widget _buildOptionsList(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, left: 16.w, right: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: TColors.whiteColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(color: TColors.greyColor.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          children: [
            _listTile(context, icon: IconsaxPlusLinear.receipt_2_1, title: TStrings.orders.tr, onTap: () {}),
            _divider(),
            _listTile(context, icon: IconsaxPlusLinear.heart, title: TStrings.favorites.tr, onTap: () {}),
            _divider(),
            Obx(
              () => _listTile(
                context,
                icon: IconsaxPlusLinear.translate,
                title: TStrings.appLanguage.tr,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomLanguageSwitch(
                      value: controller.isArabic.value,
                      onChanged: () => controller.toggleLanguage(!controller.isArabic.value),
                      activeThumbColor: TColors.primary,
                    ),
                  ],
                ),
              ),
            ),
            _divider(),
            _listTile(context, icon: IconsaxPlusLinear.shield_tick, title: TStrings.privacyPolicy.tr, onTap: () {}),
            _divider(),
            _listTile(context, icon: IconsaxPlusLinear.message_question, title: TStrings.contactUs.tr, onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _listTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, size: 24.sp, color: TColors.primary),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: TColors.textPrimary, fontWeight: FontWeight.w500),
      ),
      trailing: trailing ?? Icon(Icons.chevron_right, size: 22.sp, color: TColors.greyColor),
    );
  }

  Widget _divider() =>
      Divider(height: 1, indent: 56.w, endIndent: 16.w, color: TColors.greyColor.withValues(alpha: 0.3));
}

class CustomLanguageSwitch extends StatefulWidget {
  final bool value;
  final void Function() onChanged;
  final Color activeThumbColor;

  const CustomLanguageSwitch({super.key, required this.value, required this.onChanged, required this.activeThumbColor});

  @override
  State<CustomLanguageSwitch> createState() => _CustomLanguageSwitchState();
}

class _CustomLanguageSwitchState extends State<CustomLanguageSwitch> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        onTap: widget.onChanged,
        child: Container(
          width: 100,
          margin: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: TColors.greyColor.withValues(alpha: .15),
            borderRadius: BorderRadius.circular(155.r),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Indicator
              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                alignment: widget.value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 50,
                  height: Get.height,
                  margin: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(color: widget.activeThumbColor, borderRadius: BorderRadius.circular(155.r)),
                ),
              ),
              // Labels
              Padding(
                padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10,
                  children: [_buildLabel("En", !widget.value), _buildLabel("ع", widget.value)],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, bool isActive) {
    return Expanded(
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? TColors.whiteColor : TColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}