import 'package:fsit_shop/export.dart';

extension IntExtension on int {
  SizedBox get sh => SizedBox(height: toDouble());

  SizedBox get sw => SizedBox(width: toDouble());

  SizedBox get swh => SizedBox(height: toDouble(), width: toDouble());

  RxInt get obs => RxInt(this);
}

extension WidgetExtension on Widget {
  Widget sb({double? h, double? w}) => SizedBox(height: h, width: w, child: this);

  Widget opacity(double value) => AnimatedOpacity(duration: animationDuration, opacity: value, child: this);

  Widget paddingAll(double value) => Padding(padding: .all(value), child: this);

  Widget aspect(double ar) => AspectRatio(aspectRatio: ar, child: this);

  Widget paddingSymmetric({double h = 0, double v = 0}) => Padding(
    padding: .symmetric(horizontal: h, vertical: v),
    child: this,
  );

  Widget paddingOnly({double left = 0, double top = 0, double right = 0, double bottom = 0}) => Padding(
    padding: .only(left: left, top: top, right: right, bottom: bottom),
    child: this,
  );

  Widget expanded({int? flex}) => Expanded(flex: flex ?? 1, child: this);

  Widget color(Color color) => AnimatedContainer(color: color, duration: animationDuration, child: this);

  Widget boxDecoration(BoxDecoration decoration) =>
      AnimatedContainer(duration: animationDuration, decoration: decoration, child: this);
}