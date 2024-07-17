import 'package:flutter/material.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';

class AppToolbarView extends StatefulWidget implements PreferredSizeWidget {
  final String? titleName;

  AppToolbarView(
      {Key? key,
      this.titleName,
      this.preferredSize = const Size.fromHeight(70.0)})
      : super(key: key);

  @override
  State<AppToolbarView> createState() => _AppToolbarViewState();

  @override
  Size preferredSize;
}

class _AppToolbarViewState extends State<AppToolbarView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        // color: Palette.getBackgroundColorWithOpacity(),
        height: kToolbarHeight,
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context, true);
              },
              child: SizedBox(
                height: 48,
                width: 48,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Theme.of(context).iconTheme.color,
                  size: 18,
                ),
              ),
            ),
            Flexible(
              child: Center(
                child: Text(
                  widget.titleName ?? '',
                  style: TextStyle(
                      // color: Palette.black,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                      fontSize: mediumTextSize,
                      fontFamily: Strings.fontFamily,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}
