import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';

class DefaultToolBar extends StatefulWidget {
  final String? titleName;

  const DefaultToolBar({Key? key,     this.titleName,
  }) : super(key: key);

  @override
  State<DefaultToolBar> createState() => _DefaultToolBarState();
}

class _DefaultToolBarState extends State<DefaultToolBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      // color: Palette.primaryColor,
      color: Theme.of(context).colorScheme.primary,
      width: double.infinity,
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
                  Icons.arrow_back,
                  color: Palette.white,
                  size: 18,
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 40,
          ),
          Flexible(
            flex: 3,
            fit: FlexFit.tight,
            child: Text(
              widget.titleName ?? '',
              style: const TextStyle(
                  color: Palette.white,
                  fontSize: mediumTextSize,
                  fontFamily: Strings.fontFamily,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }
}
