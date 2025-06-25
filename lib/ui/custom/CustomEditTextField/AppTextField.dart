import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

import '../../../configs/Palette.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final Color baseColor = Colors.grey;
  final Color borderColor = Colors.grey;
  final Color errorColor = Colors.red;
  final bool hasError;
  final String? errorText;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final bool isEnabled;
  final borderWidth = 1;

  //final List<TextInputFormatter> inputFormatters;
  final String? Function(String?)? validator;

  final GlobalKey<FormFieldState>? formFieldKey;

  final Function onChanged;
  final VoidCallback? onEditingComplete;

  AppTextField({
    Key? key,
    this.label = '',
    required this.controller,
    required this.onChanged,
    this.onEditingComplete,
    this.errorText,
    this.textInputAction = TextInputAction.done,
    this.formFieldKey,
    this.validator,
    this.hasError = false,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.isEnabled = true,
    required this.maxLines,
    this.inputFormatters,
  }) : super(key: key);

  @override
  AppTextFieldState createState() => AppTextFieldState();
}

class AppTextFieldState extends State<AppTextField> {
  Color currentBorderColor = Palette.borderColor;
  FocusNode focusNode = FocusNode();
  double width = 1;

  @override
  void initState() {
    super.initState();
    currentBorderColor = widget.borderColor;
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    super.dispose();
    /*focusNode.dispose();
    widget.controller.dispose();*/
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: widget.obscureText,
          enabled: widget.isEnabled,
          focusNode: focusNode,
          maxLines: widget.maxLines,
          validator: widget.validator,
          key: widget.formFieldKey,
          style: regularTextStyle(context.regularTextColor, true),
          onEditingComplete: widget.onEditingComplete,
          onChanged: (text) {
            widget.onChanged(text);
            if (widget.formFieldKey != null) {
              validateField(widget.formFieldKey!);
            }
            //requestFocus();
          },
          onTap: () {
            requestFocus();
          },
          inputFormatters: widget.inputFormatters,
          // decoration: inputDecoration(widget.label, widget.hasError, widget.errorText),
          decoration: InputDecoration(
            filled: true,
            // fillColor: Palette.editTextBgColor,
            //hintText: label ?? '',
            labelText: widget.label ?? '',
            // hintStyle: const TextStyle(color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
            labelStyle: TextStyle(
                color: focusNode.hasFocus ? (widget.hasError ? Palette.editTextErrorColor : Palette.textColor) : Palette.hintTextColor,
                fontSize: regularTextSize),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: getBorderColor(), width: width),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: getBorderColor(), width: width),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: getBorderColor(), width: width),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            contentPadding: const EdgeInsets.only(left: padding, right: padding, top: padding),
            errorText: widget.hasError ? widget.errorText : null,
          ),
        ),
      ],
    );
  }

  requestFocus() {
    setState(() {
      FocusScope.of(context).requestFocus(focusNode);
    });
  }

  getBorderColor() {
    if (focusNode.hasFocus) {
      //return Palette.primaryColor;
      return Palette.borderColor;
    } else {
      return Palette.borderColor;
    }
  }

  void validateField(GlobalKey<FormFieldState> fieldKey) {
    if (fieldKey.currentState != null) {
      fieldKey.currentState!.validate(); // Validate only the specific field
    }
  }
}
