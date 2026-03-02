import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:fsit_shop/export.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.child,
    this.shadowColor,
    this.height,
    this.width,
    this.isBordered = true,
    this.withShadow = true,
    this.padding,
    this.noPadding = false,
    this.isCentered = false,
  });

  final Widget child;
  final double? padding;
  final bool noPadding;
  final double? height;
  final double? width;
  final bool isBordered;
  final bool withShadow;
  final bool isCentered;
  final Color? shadowColor;

  @override
  Widget build(BuildContext context) {
    return AnimationConfiguration.synchronized(
      duration: animationDuration,
      child: SlideAnimation(
        duration: animationDuration,
        verticalOffset: .810,
        delay: delayDuration,
        curve: curves,
        child: FadeInAnimation(
          duration: halfAnimationDuration,
          child: ScaleAnimation(
            scale: scaleFactor,
            delay: delayDuration,
            duration: halfAnimationDuration,
            curve: curves,
            child: SlideAnimation(
              verticalOffset: scaleFactor * 10,
              delay: delayDuration,
              duration: halfAnimationDuration,
              curve: curves,
              child: AnimatedContainer(
                width: width ?? Get.width,
                height: height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: TColors.whiteColor,
                  boxShadow: withShadow
                      ? [
                          TColors.boxShadow(
                            color: shadowColor ?? TColors.greyColor,
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                alignment: isCentered ? Alignment.center : null,
                padding: noPadding ? EdgeInsets.zero : EdgeInsets.all(padding ?? 14.r),
                duration: animationDuration,
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}