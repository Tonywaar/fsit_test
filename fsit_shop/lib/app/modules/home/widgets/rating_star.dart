import 'package:fsit_shop/export.dart';

class RatingStar extends StatelessWidget {
  final double value;

  const RatingStar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Icon(CupertinoIcons.star_fill, size: 20, color: Colors.grey.shade300),
        ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: value, // هون نسبة التعبئة
            child: Icon(CupertinoIcons.star_fill, size: 20, color: Colors.amber),
          ),
        ),
      ],
    );
  }
}