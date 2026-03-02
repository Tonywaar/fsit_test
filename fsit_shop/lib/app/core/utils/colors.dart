import 'package:flutter/material.dart';
import 'package:fsit_shop/export.dart';

class TColors {
  static const Color primary = Color(0xFFF31313);

  static const Color bgColor = Color(0xfff3f3f3);
  static const Color whiteColor = Color(0xFFffffff);
  static const Color greyColor = Color(0xffB5B5B5);

  static const Color redColor = Color(0xFFFF776F);
  static const Color greenColor = Color(0xFF5BD77E);
  static const Color darkGreenColor = Color(0xFF198A3B);
  static const Color yellowColor = Color(0xffF5C044);

  static const Color textPrimary = Color(0xFF0E0F12);
  static const Color textSecondary = Color(0xff373737);
  static const Color textGrey = Color(0xFF555555);

  static BoxShadow boxShadow({Color? color, double? blurRadius, Offset? offset}) {
    return BoxShadow(
      color: (color ?? textPrimary).withValues(alpha: .35),
      blurRadius: blurRadius ?? 5,
      offset: offset ?? const Offset(0, 5),
    );
  }

  static LinearGradient gradient = LinearGradient(
    colors: [TColors.redColor, TColors.primary],
    begin: AlignmentGeometry.topLeft,
    end: AlignmentGeometry.bottomRight,
  );
}