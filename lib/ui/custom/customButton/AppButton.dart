import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? color;
  final double? minWidth;
  final double? height;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final ButtonStyleEnum? buttonStyle;

  const AppButton(
      {Key? key,
      required this.text,
      required this.onPressed,
      this.color,
      this.minWidth,
      this.height = 40.0,
      this.textStyle,
      this.padding,
      this.buttonStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isStroke = (buttonStyle == ButtonStyleEnum.stroke) ? true : false;
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: minWidth ?? 0, // Flexible min width
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: isStroke ? strokeStyle() : filledStyle(),
        child: Text(
          text,
          style: textStyle ??
              TextStyle(
                  fontSize: 16, color: isStroke ? Palette.red : Colors.white),
        ),
      ),
    );
  }

  ButtonStyle filledStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: color ?? Palette.primaryColor,
      minimumSize: Size(minWidth ?? double.infinity, height!),
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(buttonRadius)),
      ),
    );
  }

  ButtonStyle strokeStyle() {
    return ElevatedButton.styleFrom(
      side: const BorderSide(color: Colors.red, width: 1),
      backgroundColor: Palette.white,
      foregroundColor: Palette.black,
      minimumSize: Size(minWidth ?? double.infinity, height!),
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(buttonRadius)),
      ),
    );
  }
}
