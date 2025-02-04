import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? color;
  final double? minWidth;
  final double? height;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const AppButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color,
    this.minWidth,
    this.height = 50.0,
    this.textStyle,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: minWidth ?? 0, // Flexible min width
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Palette.primaryColor,
          minimumSize: Size(minWidth ?? double.infinity, height!),
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(buttonRadius)),
          ),
        ),
        child: Text(
          text,
          style:
              textStyle ?? const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }
}
