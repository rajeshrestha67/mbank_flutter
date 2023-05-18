import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomEditTextField extends StatefulWidget {
  final String labelName;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool isPassword;
  final String hintText;

  const CustomEditTextField(
      {Key? key,
      required this.labelName,
      required this.keyboardType,
      required this.inputFormatters,
      required this.isPassword,
      required this.hintText})
      : super(key: key);

  @override
  State<CustomEditTextField> createState() => _CustomEditTextFieldState();
}

class _CustomEditTextFieldState extends State<CustomEditTextField> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child:
          // Text(
          //   widget.labelName,
          //   style: const TextStyle(
          //       color: Colors.black,
          //       fontSize: 15,
          //       fontWeight: FontWeight.normal),
          // ),

          SizedBox(
        height: 60,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(

            obscureText: widget.isPassword,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.deepPurple)),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.deepPurple),
              ),
              labelText: widget.labelName,
              isDense: true,
              labelStyle: const TextStyle(fontSize: 12,color: Colors.deepPurple),
              hintText: widget.hintText,
              hintStyle: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontFamily: "OpenSans",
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
