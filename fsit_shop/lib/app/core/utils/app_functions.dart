import 'package:fsit_shop/export.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class AppFunctions {
  static void print(dynamic object) {
    if (!kReleaseMode) {
      print(object);
    }
  }

  static String? requiredValidator(String? val) {
    if (val == null || val.isEmpty) {
      return TStrings.textRequired.tr;
    } else {
      return null;
    }
  }

  static String? nameValidator(String? val) {
    if (val == null || val.isEmpty) {
      return TStrings.textRequired.tr;
    } else if (!RegExp(r'^[a-zA-Z]+$').hasMatch(val)) {
      return TStrings.nameNotValid.tr;
    } else {
      return null;
    }
  }

  static bool isLTR(String text) {
    final englishRegex = RegExp(r'[a-zA-Z]');
    final arabicRegex = RegExp(r'[\u0600-\u06FF]');
    final englishCount = text.splitMapJoin(englishRegex, onMatch: (m) => m.group(0) ?? '', onNonMatch: (n) => '');
    final arabicCount = text.splitMapJoin(arabicRegex, onMatch: (m) => m.group(0) ?? '', onNonMatch: (n) => '');
    return englishCount.length >= arabicCount.length;
  }

  static void setStatusBarStyle() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: TColors.whiteColor,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: TColors.whiteColor,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  static void showErrorDialog({required String title, required String description}) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r + 25.w)),
        child: Padding(
          padding: EdgeInsets.all(25.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(IconsaxPlusBold.warning_2, size: 60.w),
              20.verticalSpace,
              Text(
                title.tr,
                style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              10.verticalSpace,
              Text(description, style: Get.textTheme.bodyMedium, textAlign: TextAlign.center),
              25.verticalSpace,
              CustomButton(title: TStrings.ok.tr, onTap: () => Get.back()),
            ],
          ),
        ),
      ),
    );
  }

  // static void showLogoutDialog({required VoidCallback onConfirm}) {
  //   Get.dialog(
  //     Dialog(
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r + 25.w)),
  //       child: Padding(
  //         padding: EdgeInsets.all(25.w),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Icon(IconsaxPlusBold.warning_2, size: 60.w),
  //             20.verticalSpace,
  //             Text(
  //               TStrings.logoutConfirmationTitle.tr,
  //               style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
  //               textAlign: TextAlign.center,
  //             ),
  //             10.verticalSpace,
  //             Text(TStrings.logoutConfirmationDesc.tr, style: Get.textTheme.bodyMedium, textAlign: TextAlign.center),
  //             25.verticalSpace,
  //             Row(
  //               children: [
  //                 Expanded(
  //                   child: CustomButton(
  //                     title: TStrings.cancel.tr,
  //                     color: TColors.greyColor.withValues(alpha: .25),
  //                     textColor: TColors.textGrey,
  //                     onTap: () => Get.back(),
  //                   ),
  //                 ),
  //                 15.horizontalSpace,
  //                 Expanded(
  //                   child: CustomButton(
  //                     title: TStrings.logout.tr,
  //                     color: TColors.redColor,
  //                     onTap: () {
  //                       Get.back();
  //                       onConfirm();
  //                     },
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
}