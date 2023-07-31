import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../../configs/Strings.dart';

class CustomEditTextField extends StatefulWidget {
  final String labelName;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool isPassword;
  final String hintText;
  final Function(String) inputData;

  final String errorMsg;

  const CustomEditTextField(
      {Key? key,
      required this.labelName,
      required this.keyboardType,
      required this.inputFormatters,
      required this.isPassword,
      required this.hintText,
      required this.inputData,
      required this.errorMsg})
      : super(key: key);

  @override
  State<CustomEditTextField> createState() => _CustomEditTextFieldState();
}

class _CustomEditTextFieldState extends State<CustomEditTextField> {
  String textValue = '';
  final TextEditingController textEditingController = TextEditingController();
  bool isValidation = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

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
            controller: textEditingController,
            obscureText: widget.isPassword,
            style: TextStyle(
              fontFamily: Strings.fontFamily,
            ),
            onChanged: (value) {
              setState(() {
                isValidation = false;
                textValue = textEditingController.text.toString();
                widget.inputData(textValue);
                if (textValue.isNotEmpty) {
                  isValidation = true;
                } else {
                  isValidation;
                }
              });
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: Palette.primaryColor)),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Palette.primaryColor),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 10.0,
                horizontal: 10.0,
              ),
              labelText: widget.labelName,
              errorMaxLines: 2,
              errorStyle: const TextStyle(
                height: 0.1,
                fontSize: 8,
                fontFamily: Strings.fontFamily,
              ),
              errorText: isValidation ? null : widget.errorMsg,
              isDense: true,
              labelStyle: TextStyle(
                fontSize: 12,
                color: Palette.primaryColor,
                fontFamily: Strings.fontFamily,
              ),
              hintText: widget.hintText,
              hintStyle: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontFamily: Strings.fontFamily,
                fontWeight: FontWeight.w300,
              ),
              // hintText: widget.hintText,
            ),
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            textInputAction: TextInputAction.next,
          ),
        ),
      ),
    );
  }
}

// Widget customTextField(String labelName,TextInputType textInputType) {
//   return TextFormField(
//     decoration: InputDecoration(
//         filled: true,
//         fillColor: Palette.editTextBgColor,
//         prefixIcon: const Icon(Icons.person_2_outlined),
//         hintText: labelName,
//         hintStyle: const TextStyle(
//             color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
//         enabledBorder: OutlineInputBorder(
//           borderSide: const BorderSide(
//               color: Palette.editTextStrokeColor, width: 0.6),
//           borderRadius: BorderRadius.circular(30),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderSide: const BorderSide(
//               color: Palette.editTextStrokeColor, width: 0.6),
//           borderRadius: BorderRadius.circular(30.0),
//         ),
//         contentPadding: const EdgeInsets.all(0.0)),
//     keyboardType: textInputType,
//     textInputAction: TextInputAction.next,
//     validator: (value) => null,
//   );
// }

// child: Container,
// height: 50,
// margin: const EdgeInsets.all(10.0),
// decoration: BoxDecoration(
// borderRadius: BorderRadius.circular(15.0), //Use this code to make rounded corners
// color: const Color(0xffCCCCCC),
// ),
// child: const TextField(
// decoration: InputDecoration(
// border: InputBorder.none,
// hintText: labelName,
// hintStyle:
// TextStyle(color: Colors.blue),
// focusColor: Colors.blue,
// ),
// maxLines: 1,
// style: TextStyle(
// fontSize: 8,
// color: Colors.black),
//
//
// ),
// // child: const Text('This box has rounded corners!'),
