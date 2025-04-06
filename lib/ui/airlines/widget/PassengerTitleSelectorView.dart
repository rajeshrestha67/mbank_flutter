import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

class PassengerTitleSelectorView extends StatefulWidget {
  final Function(String) titleSelected;

  const PassengerTitleSelectorView({super.key, required this.titleSelected});

  @override
  State<PassengerTitleSelectorView> createState() => _PassengerTitleSelectorViewState();
}

class _PassengerTitleSelectorViewState extends State<PassengerTitleSelectorView> {
  List<String> titleList = ["Mr.", "Mrs."];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 300,
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          children: [
            closeBtn(),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Title",
                style: largeTextStyle(Palette.textColor, true),
              ),
            ),
            const SizedBox(height: 32),
            loadTitleList(),
          ],
        ),
      ),
    );
  }

  Widget closeBtn() {
    return Align(
      alignment: Alignment.topRight,
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Image.asset(
          "assets/icons/ic_close_solid.png",
          height: 25,
          width: 25,
          color: Palette.iconColor,
        ),
      ),
    );
  }

  Widget loadTitleList() {
    return Expanded(
      child: ListView.builder(
        itemCount: titleList.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              widget.titleSelected(titleList[index]);
              Navigator.pop(context);
            },
            child: InkWell(
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Text(
                  titleList[index],
                  style: regularTextStyle(Palette.textColor, false),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
