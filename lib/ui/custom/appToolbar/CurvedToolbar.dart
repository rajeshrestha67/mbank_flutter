import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class CurvedToolBar extends StatefulWidget implements PreferredSizeWidget {
  final String? titleName;

  CurvedToolBar(
      {Key? key,
      this.titleName,
      this.preferredSize = const Size.fromHeight(90.0)})
      : super(key: key);

  @override
  State<CurvedToolBar> createState() => _CurvedToolBarState();

  @override
  Size preferredSize;
}

class _CurvedToolBarState extends State<CurvedToolBar> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        //color: Palette.getBackgroundColorWithOpacity(),
        child: Container(
          height: 90,
          decoration: BoxDecoration(
            color: Palette.primaryColor,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: padding, top: padding),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context, true);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: Palette.white,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Text(
                    (widget.titleName != null) ? widget.titleName! : "",
                    style: semiMediumTextStyle(Palette.white,false),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
