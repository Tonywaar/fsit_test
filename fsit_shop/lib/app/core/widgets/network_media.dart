import 'package:shimmer/shimmer.dart';

import '../../../export.dart';

class NetworkMedia extends StatelessWidget {
  final String mediaUrl;
  final Color? color;
  final double? size;
  final bool isCover;

  const NetworkMedia(this.mediaUrl, {super.key, this.color, this.size, this.isCover = true});

  @override
  Widget build(BuildContext context) {
    return toNetworkImage(isCover: isCover);
  }

  Widget toNetworkImage({bool isCover = true, double? size}) => CachedNetworkImage(
    imageUrl: mediaUrl,
    fit: isCover ? BoxFit.cover : BoxFit.contain,
    progressIndicatorBuilder: (context, child, loadingProgress) => Shimmer.fromColors(
      baseColor: Theme.of(context).cardColor,
      highlightColor: Theme.of(context).dividerColor,
      child: Container(width: 50, height: 50, color: Colors.grey),
    ),
    errorWidget: (context, url, error) => Container(child: Opacity(opacity: .25, child: Icon(IconsaxPlusLinear.image))),

    // errorBuilder: (_, __, ___) => Container(color: TColors.greyColor.withValues(alpha: 0.3), child: Icon(Icons.image_not_supported, size: 48.sp, color: TColors.greyColor)),
    //        errorBuilder: (_, __, ___) => Container(width: 80.w, height: 80.w, color: TColors.greyColor.withValues(alpha: 0.3), child: Icon(Icons.image_not_supported, color: TColors.greyColor)),
    //
  );
}