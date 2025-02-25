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
      constraints: const BoxConstraints(minHeight: 50), // Minimum height is 50
      decoration: border(Palette.borderColor),
      padding: const EdgeInsets.symmetric(horizontal: padding, vertical: 8),
      child: IntrinsicHeight( // Adjusts height based on child content
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                style: regularTextStyle(Palette.textColor, false),
                softWrap: true,
                maxLines: null, // No line limit
                overflow: TextOverflow.visible, // Prevent truncation
              ),
            ),
            const SizedBox(width: 8),
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                "assets/icons/ic_right_arrow.png",
                height: 15,
                width: 15,
                color: Palette.hintTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

