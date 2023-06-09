import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';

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
      height: 80,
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
                  Icons.arrow_back_ios_new,
                  color: Palette.primaryColor,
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
                  color: Palette.black,
                  fontSize: Dimens.mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }
}
