import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

/// The three looks CustomButton can have.
enum ButtonType { elevated, outlined, text }

/// Lab 3A: one reusable button for the whole app (Follow, Message, ...).
///
/// Unlike the lab sample, this is a StatelessWidget with `final` fields:
/// the sample had to use `late` fields and `// ignore: must_be_immutable`
/// because it changed `widget.buttonType` inside build(). Here the type is
/// an enum, so there is nothing to change and no warning to silence.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = ButtonType.elevated,
    this.icon,
    this.fontColor,
    this.backgroundColor = APP_PRIMARY,
    this.outlineColor = APP_PRIMARY,
  });

  final String buttonName;
  final VoidCallback? onPressed;
  final ButtonType buttonType;
  final IconData? icon;
  final Color? fontColor;
  final Color backgroundColor;
  final Color outlineColor;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(22),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    // Default text color: white on a filled button, the brand color otherwise.
    final textColor =
        fontColor ??
        (buttonType == ButtonType.elevated ? Colors.white : APP_PRIMARY);

    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: ScreenUtil().setSp(16), color: textColor),
          SizedBox(width: ScreenUtil().setWidth(6)),
        ],
        CustomText(
          text: buttonName,
          fontSize: ScreenUtil().setSp(13),
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ],
    );

    switch (buttonType) {
      case ButtonType.outlined:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: shape,
            side: BorderSide(color: outlineColor),
          ),
          child: label,
        );
      case ButtonType.text:
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(padding: padding, shape: shape),
          child: label,
        );
      case ButtonType.elevated:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: padding,
            shape: shape,
            backgroundColor: backgroundColor,
            elevation: 0,
          ),
          child: label,
        );
    }
  }
}
