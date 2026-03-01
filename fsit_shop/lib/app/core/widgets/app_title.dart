import 'package:flutter/cupertino.dart';
import 'package:fsit_shop/export.dart';

class AppTitle extends StatelessWidget {
  final String title, description;
  final VoidCallback? customBackFunction;

  const AppTitle({super.key, required this.title, required this.description, this.customBackFunction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              if (Navigator.canPop(context)) ...[
                15.verticalSpace,
                GestureDetector(
                  onTap: () {
                    if (customBackFunction != null) {
                      customBackFunction?.call();
                    } else {
                      Get.back();
                    }
                  },
                  child: Icon(CupertinoIcons.back, color: TColors.primary, size: 30),
                ),
                50.verticalSpace,
              ] else ...[
                100.verticalSpace,
              ],
              Text(title.tr, style: Theme.of(context).textTheme.headlineLarge),
              5.verticalSpace,
              Text(description.tr, style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
      ],
    );
  }
}