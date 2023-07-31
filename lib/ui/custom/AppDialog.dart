import 'package:flutter/material.dart';

import '../../configs/Dimens.dart';
import '../../configs/Palette.dart';
import '../../configs/Strings.dart';

showWarningDialog(BuildContext context, String title, String description) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0)), //this right here
          child: Container(
            height: 200,
            child:Padding(
              padding: const EdgeInsets.all(padding),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/icons/ic_info.png",
                    height: 50,
                    width: 50,
                    color: Palette.errorColor,
                  ),
                  const SizedBox(
                    height: margin,
                  ),
                  Text(
                    title ?? '',
                  ),
                  const SizedBox(
                    height: margin,
                  ),
                  Text(
                    description ?? '',
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          //Get.back();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                              color: Palette.red,
                              fontSize: smallTextSize,
                              fontFamily: Strings.fontFamily),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // onPressedGet.back();
                          // callback;
                        },
                        // onPressed: callback,
                        child: const Text("ok"),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      });
}
