import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';

import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final Color baseColor = Colors.grey;
  final Color borderColor = Colors.grey;
  final Color errorColor = Colors.red;
  final bool hasError;
  final String errorText;
  final int maxLines;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final bool isEnabled;

  //final List<TextInputFormatter> inputFormatters;
  //final Function validator;
  final Function onChanged;

  const AppTextField({
    Key? key,
    required this.label,
    required this.controller,
    required this.onChanged,
    required this.errorText,
    this.textInputAction = TextInputAction.done,
    this.hasError = false,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.isEnabled = true, required this.maxLines,
  }) : super(key: key);

  @override
  AppTextFieldState createState() => AppTextFieldState();
}

class AppTextFieldState extends State<AppTextField> {
  Color currentBorderColor = Colors.amber;
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    currentBorderColor = widget.borderColor;
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    super.dispose();
    focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /*  Text(widget.label),
        const SizedBox(height: halfMargin),*/
        TextField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: widget.obscureText,
          enabled: widget.isEnabled,
          focusNode: focusNode,
          maxLines: widget.maxLines,
          onChanged: (text) {
            widget.onChanged(text);
          },
          onTap: () {
            setState(() {
              FocusScope.of(context).requestFocus(focusNode);
            });
          },
          // decoration: inputDecoration(widget.label, widget.hasError, widget.errorText),
          decoration: InputDecoration(
            filled: true,
            fillColor: Palette.editTextBgColor,
            //hintText: label ?? '',
            labelText: widget.label ?? '',
            hintStyle: const TextStyle(
                color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
            labelStyle: TextStyle(
              color: focusNode.hasFocus
                  ? (widget.hasError
                      ? Palette.editTextErrorColor
                      : Palette.primaryColor)
                  : Palette.hintTextColor,
              fontSize: smallTextSize
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: getBorderColor(), width: 0.6),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: getBorderColor(), width: 0.6),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: getBorderColor(), width: 0.6),
            ),
            /*errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(
            color: hasError
                ? Palette.editTextErrorColor
                : Palette.editTextStrokeColor,
            width: 0.6),
              // CustomEditTextField(
              //     labelName: Strings.amount,
              //     keyboardType: TextInputType.number,
              //     inputFormatters: <TextInputFormatter>[
              //       FilteringTextInputFormatter.digitsOnly
              //     ],
              //     isPassword: false,
              //     hintText: "Enter the amount", inputValue: TextEditingController().text, errorMsg: 'destination account Number empty', isValidation: (bool ) {  },),
      ),*/
            contentPadding: const EdgeInsets.only(left: 10, right: 10),
            errorText: widget.hasError ? widget.errorText : null,
          ),
        ),
      ],
    );
  }

  getBorderColor() {
    if (focusNode.hasFocus) {
      return Palette.primaryColor;
    } else {
      return Palette.editTextStrokeColor;
    }
  }
}
