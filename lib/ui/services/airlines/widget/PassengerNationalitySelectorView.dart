import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';

class PassengerNationalitySelectorView extends StatefulWidget {
  late List<AirlinesNationalityDetails> nationalityList;
  final Function(AirlinesNationalityDetails) itemSelected;

  PassengerNationalitySelectorView({super.key, required this.itemSelected, required this.nationalityList});

  @override
  State<PassengerNationalitySelectorView> createState() => _PassengerNationalitySelectorViewState();
}

class _PassengerNationalitySelectorViewState extends State<PassengerNationalitySelectorView> {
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
                "Nationality",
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
        itemCount: widget.nationalityList.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              widget.itemSelected(widget.nationalityList[index]);
              Navigator.pop(context);
            },
            child: InkWell(
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Text(
                  widget.nationalityList[index].nationalityName ?? "",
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
