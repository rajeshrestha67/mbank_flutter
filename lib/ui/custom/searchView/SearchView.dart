import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import '../../../configs/Palette.dart';

class SearchView extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final Color baseColor = Colors.grey;
  final Color borderColor = Colors.grey;
  final Color errorColor = Colors.red;
  final int maxLines;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool isEnabled;
  final borderWidth = 1;

  final GlobalKey<FormFieldState>? formFieldKey;

  final Function onChanged;
  final VoidCallback? onEditingComplete;

  const SearchView({
    Key? key,
    this.label = '',
    required this.controller,
    required this.onChanged,
    this.onEditingComplete,
    this.textInputAction = TextInputAction.done,
    this.formFieldKey,
    this.keyboardType = TextInputType.text,
    this.isEnabled = true,
    required this.maxLines,
  }) : super(key: key);

  @override
  SearchViewState createState() => SearchViewState();
}

class SearchViewState extends State<SearchView> {
  Color currentBorderColor = Palette.borderColor;
  FocusNode focusNode = FocusNode();
  double width = 0.6;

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
        TextField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          enabled: widget.isEnabled,
          focusNode: focusNode,
          maxLines: widget.maxLines,
          key: widget.formFieldKey,
          onEditingComplete: widget.onEditingComplete,
          onChanged: (text) {
            widget.onChanged(text);
          },
          onTap: () {
            requestFocus();
          },
          decoration: InputDecoration(
            filled: true,
            prefixIcon: const Icon(Icons.search),
            hintText: widget.label,
            hintStyle: const TextStyle(
              color: Palette.hintTextColor,
              fontFamily: Strings.fontFamily,
            ),
            labelStyle: TextStyle(color: focusNode.hasFocus ? Palette.textColor : Palette.hintTextColor, fontSize: smallTextSize),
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
      return Palette.borderColor;
    } else {
      return Palette.borderColor;
    }
  }
}
