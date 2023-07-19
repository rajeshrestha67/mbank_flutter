import 'package:flutter/material.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class AppToolbarView extends StatefulWidget {
  final String? titleName;

  const AppToolbarView({
    Key? key,
    this.titleName,
  }) : super(key: key);

  @override
  State<AppToolbarView> createState() => _AppToolbarViewState();
}

class _AppToolbarViewState extends State<AppToolbarView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context, true);
            },
            child: const SizedBox(
              height: 48,
              width: 48,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Palette.primaryColor,
                size: 18,
              ),
            ),
          ),
          Flexible(
            child: Center(
              child: Text(
                widget.titleName ?? '',
                style: const TextStyle(
                    color: Palette.black,
                    fontSize: mediumTextSize,
                    fontFamily: Strings.fontFamily,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
          const SizedBox(width: 48)
        ],
      ),
    );
  }
}
