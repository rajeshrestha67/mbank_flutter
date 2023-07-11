import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../configs/Palette.dart';

class CustomRemarksTextField extends StatefulWidget {
  final String labelName;
  const CustomRemarksTextField({Key? key, required this.labelName,
   }) : super(key: key);

  @override
  State<CustomRemarksTextField> createState() => _CustomRemarksTextFieldState();
}

class _CustomRemarksTextFieldState extends State<CustomRemarksTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 60,
        width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            maxLines: 6,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                  borderSide: BorderSide(color: Palette.primaryColor)),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Palette.primaryColor),
              ),
              labelText: widget.labelName,
              isDense: true,
              labelStyle:
              const TextStyle(fontSize: 12, color: Palette.primaryColor),
              hintStyle: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontFamily: "OpenSans",
                fontWeight: FontWeight.w300,
              ),
              // hintText: widget.hintText,
            ),
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.next,
          ),
        ),
      ),
    );

  }
}
