import 'package:flutter/material.dart';

import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class CustomFormField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String? hintText;
  final String? errorText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Function()? suffixIconOnPressed;
  final bool obscureText;
  final FocusNode focusNode;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final bool? readOnly;

  const CustomFormField({super.key,
    required this.controller,
    required this.labelText,
    this.hintText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixIconOnPressed,
    this.obscureText = false,
    required this.focusNode,
    this.keyboardType,
    this.readOnly,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: keyboardType,
      textInputAction: TextInputAction.done,
      controller: controller,
      obscureText: suffixIcon == Icons.visibility_off,
      onTap: onTap,
      readOnly: readOnly ?? false,

      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon),
        hintText: labelText,
        hintStyle: const TextStyle(
            color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
        filled: true,
        // fillColor: Palette.editTextBgColor,
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
          borderRadius: BorderRadius.circular(5.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 1),
          borderRadius: BorderRadius.circular(5.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 1),
          borderRadius: BorderRadius.circular(5.0),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10.0,
          horizontal: 15.0,
        ),
        errorText: errorText ?? "",
      ),


    );
  }
}
