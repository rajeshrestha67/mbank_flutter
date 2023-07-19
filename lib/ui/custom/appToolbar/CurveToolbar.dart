import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class CurveToolBar extends StatefulWidget {
  const CurveToolBar({Key? key}) : super(key: key);

  @override
  State<CurveToolBar> createState() => _CurveToolBarState();
}

class _CurveToolBarState extends State<CurveToolBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
          color: Palette.primaryColor,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Flexible(
            flex: 1,
            fit: FlexFit.tight,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context, true);
              },
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Palette.white,
                  size: 16,
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
           const Flexible(
            flex: 3,
            fit: FlexFit.tight,
            child: Text(
              Strings.confirmTransaction,
              style: TextStyle(
                  color: Palette.white,
                  fontSize: 16,
                  fontFamily: Strings.fontFamily,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }
}
