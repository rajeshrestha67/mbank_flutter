import 'package:flutter/material.dart';

import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final Function()? suffixIconOnPressed;
  final bool obscureText;
  final FocusNode focusNode;

  const CustomTextField({super.key,
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
    this.suffixIcon,
    this.suffixIconOnPressed,
    this.obscureText = false,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      controller: controller,
      obscureText: suffixIcon == Icons.visibility_off,
      // decoration: InputDecoration(
      //   labelText: labelText,
      //   border: OutlineInputBorder(
      //     borderRadius: BorderRadius.circular(20),
      //   ),
      //   prefixIcon: Icon(prefixIcon),
      //   suffixIcon: suffixIcon != null
      //       ? IconButton(
      //     icon: Icon(suffixIcon),
      //     onPressed: suffixIconOnPressed,
      //   )
      //       : null,
      // ),
      decoration: InputDecoration(
        filled: true,
        // fillColor: Palette.editTextBgColor,
        prefixIcon: Icon(prefixIcon),
        hintText: labelText,
        hintStyle: const TextStyle(
            color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(
              color: Palette.editTextStrokeColor, width: 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              color: Palette.editTextStrokeColor, width: 0.6),
          borderRadius: BorderRadius.circular(30.0),
        ),
        contentPadding: const EdgeInsets.all(0.0),
      ),
    );
  }
}
