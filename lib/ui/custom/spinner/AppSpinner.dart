import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

class AppSpinner extends StatelessWidget {
  final String title;

  const AppSpinner({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 50,
        decoration: border(Palette.borderColor),
        child: Padding(
          padding: const EdgeInsets.only(left: padding, right: padding),
          child: Row(
            children: [
              Text(
                title,
                style: regularTextStyle(Palette.textColor, false),
              ),
              const Spacer(),
              Image.asset(
                "assets/icons/ic_right_arrow.png",
                height: 15,
                width: 15,
                color: Palette.hintTextColor,
              )
            ],
          ),
        ));
  }
}
