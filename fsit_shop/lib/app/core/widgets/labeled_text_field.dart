import 'package:fsit_shop/export.dart';

class LabeledTextField extends StatefulWidget {
  const LabeledTextField({
    super.key,
    required this.label,
    this.hint = '',
    required this.controller,
    this.isPassword = false,
    this.isNumber = false,
    this.textAlign = TextAlign.start,
    this.isCentered = false,
    this.textDirection,
    this.primaryColor,
    this.textNextToLabel,
    this.validator,
    this.keyboardType,
    this.svgSize,
    this.suffixIcon,
    this.maxLength = 40,
    this.focusNode,
    this.nextFocusNode,
    this.textInputAction,
    this.textColor,
    this.bgColor,
    this.onFieldSubmitted,
    this.onTapOutside,
    this.onChanged,
    this.prefix,
    this.readOnly = false,
    this.autoValidateMode = false,
    this.isLTR = false,
    this.colorOfEye,
    this.labelIcon,
    this.isRequired = false,
    this.maxLines = 1,
  });

  final Widget? labelIcon;

  final bool isRequired;

  final Widget? prefix;
  final bool isPassword;
  final bool isNumber;
  final String label;
  final String hint;
  final double? svgSize;
  final TextAlign textAlign;
  final bool isLTR;
  final TextDirection? textDirection;
  final bool isCentered;
  final TextEditingController controller;
  final Color? primaryColor;
  final Widget? suffixIcon;
  final String? textNextToLabel;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int maxLength;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final Function()? onTapOutside;
  final Function(String)? onChanged;
  final Color? textColor;
  final Color? bgColor;
  final bool readOnly;
  final bool autoValidateMode;
  final Color? colorOfEye;
  final int maxLines;

  @override
  State<LabeledTextField> createState() => _LabeledTextFieldState();
}

class _LabeledTextFieldState extends State<LabeledTextField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.labelIcon != null) ...[widget.labelIcon!, 6.horizontalSpace],
            Flexible(child: Text(widget.label, style: Theme.of(context).textTheme.titleMedium)),
            if (widget.isRequired)
              Text(' *', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: TColors.redColor)),
          ],
        ),

        SizedBox(height: 12.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // if (widget.prefix != null) ...[widget.prefix!, 10.horizontalSpace],
            if (widget.isLTR)
              Directionality(textDirection: TextDirection.ltr, child: customTextField())
            else
              customTextField(),
          ],
        ),
      ],
    );
  }

  Widget customTextField() {
    return Expanded(
      child: TextFormField(
        textAlignVertical: widget.isPassword ? TextAlignVertical.center : TextAlignVertical.top,
        controller: widget.controller,
        cursorColor: TColors.primary,
        focusNode: widget.focusNode,
        textInputAction: widget.textInputAction,
        onTapOutside: (event) {
          widget.onTapOutside?.call();
          FocusScope.of(context).unfocus();
        },
        onFieldSubmitted: (value) {
          if (widget.textInputAction == TextInputAction.next) {
            FocusScope.of(context).requestFocus(widget.nextFocusNode);
          }
          widget.onFieldSubmitted?.call(value);
        },
        onChanged: (value) {
          widget.onChanged?.call(value);
        },
        autovalidateMode: widget.autoValidateMode ? AutovalidateMode.onUserInteraction : null,
        maxLength: widget.maxLength,
        textAlign: widget.isCentered ? TextAlign.center : widget.textAlign,
        textDirection: widget.textDirection,
        validator: widget.validator,
        keyboardType: widget.keyboardType ?? (widget.isNumber ? TextInputType.number : null),
        readOnly: widget.readOnly,
        maxLines: widget.maxLines,
        inputFormatters: [if (widget.isNumber) FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],

        decoration: InputDecoration(
          hint: Text(widget.hint),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        ),

        obscureText: widget.isPassword && !isVisible,
        style: TextStyle(letterSpacing: 1.15, fontSize: 18.sp),
      ),
    );
  }
}