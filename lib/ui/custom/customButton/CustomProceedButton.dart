import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../../configs/Strings.dart';

class CustomProceedButton extends StatefulWidget {
  final String titleName;
  const CustomProceedButton({Key? key,required this.titleName}) : super(key: key);

  @override
  State<CustomProceedButton> createState() => _CustomProceedButtonState();
}

class _CustomProceedButtonState extends State<CustomProceedButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0,right: 10.0,top:10.0,bottom: 10),
      child: Container(
        height: 50,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          color: Palette.primaryColor
        ),
        child:  Center(
          child: Text(widget.titleName,style: TextStyle(color: Palette.white,fontSize: 14,fontFamily: Strings.fontFamily,
              fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );

  }
}
