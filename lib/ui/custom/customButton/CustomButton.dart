import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';

class CustomButton extends StatefulWidget {
  final String titleName;

  const CustomButton({Key? key, required this.titleName}) : super(key: key);

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: Container(
        height: 35,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(buttonRadius)),
            color: Palette.primaryColor),
        child: Center(
          child: Text(
            widget.titleName,
            style: const TextStyle(
                color: Palette.white,
                fontSize: 14,
                fontFamily: Strings.fontFamily,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
