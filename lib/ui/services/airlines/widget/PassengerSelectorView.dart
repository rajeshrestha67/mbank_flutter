import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

class PassengerSelectorView extends StatefulWidget {
  final int adultPassenger;
  final int childPassenger;
  final Function(int, int) onPassengerCountChanged;

  const PassengerSelectorView({super.key, required this.adultPassenger, required this.childPassenger, required this.onPassengerCountChanged});

  @override
  State<PassengerSelectorView> createState() => _PassengerSelectorViewState();
}

class _PassengerSelectorViewState extends State<PassengerSelectorView> {
  int adult = 0;
  int children = 0;

  @override
  void initState() {
    super.initState();
    adult = widget.adultPassenger;
    children = widget.childPassenger;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          children: [
            closeBtn(),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "No of Passengers",
                style: largeTextStyle(Palette.textColor, true),
              ),
            ),
            const SizedBox(height: 32),
            adultSelectionView(),
            const SizedBox(height: margin),
            childrenSelectionView(),
            const SizedBox(height: margin),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                resetData(),
                const SizedBox(width: margin),
                applyBtn(),
              ],
            )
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

  void adultIncrement() {
    setState(() {
      adult++;
    });
  }

  void adultDecrement() {
    if (adult > 0) {
      setState(() {
        adult--;
      });
    }
  }

  void childrenIncrement() {
    setState(() {
      children++;
    });
  }

  void childrenDecrement() {
    if (children > 0) {
      setState(() {
        children--;
      });
    }
  }

  Widget adultSelectionView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Adult", style: regularTextStyle(Palette.textColor, true)),
            Text("(12+ years)", style: smallTextStyle(Palette.textColor)),
          ],
        ),
        Row(
          children: [
            adultDecrementBtn(),
            const SizedBox(width: margin),
            adultValueView(),
            const SizedBox(width: margin),
            adultIncrementBtn(),
          ],
        ),
      ],
    );
  }

  Widget adultDecrementBtn() {
    return GestureDetector(
      onTap: adultDecrement,
      child: Container(
        height: 30,
        padding: const EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Palette.getPrimaryColorWithOpacity(), // Background color
          shape: BoxShape.rectangle, // Make it circular
        ),
        child: const Icon(Icons.remove),
      ),
    );
  }

  Widget adultIncrementBtn() {
    return GestureDetector(
      onTap: adultIncrement,
      child: Container(
        height: 30,
        padding: const EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Palette.getPrimaryColorWithOpacity(), // Background color
          shape: BoxShape.rectangle, // Make it circular
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget adultValueView() {
    return Container(
      height: 30.0,
      width: 40.0,
      decoration: BoxDecoration(
        border: Border.all(color: Palette.borderColor),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Align(
        alignment: Alignment.center,
        child: Text(
          "$adult",
          style: regularTextStyle(Palette.textColor, true),
        ),
      ),
    );
  }

  Widget childrenSelectionView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Children", style: regularTextStyle(Palette.textColor, true)),
            Text("(2-12 years)", style: smallTextStyle(Palette.textColor)),
          ],
        ),
        Row(
          children: [
            childrenDecrementBtn(),
            const SizedBox(width: margin),
            childrenValueView(),
            const SizedBox(width: margin),
            childrenIncrementBtn(),
          ],
        ),
      ],
    );
  }

  Widget childrenDecrementBtn() {
    return GestureDetector(
      onTap: childrenDecrement,
      child: Container(
        height: 30,
        padding: const EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Palette.getPrimaryColorWithOpacity(), // Background color
          shape: BoxShape.rectangle, // Make it circular
        ),
        child: const Icon(Icons.remove),
      ),
    );
  }

  Widget childrenIncrementBtn() {
    return GestureDetector(
      onTap: childrenIncrement,
      child: Container(
        height: 30,
        padding: const EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Palette.getPrimaryColorWithOpacity(), // Background color
          shape: BoxShape.rectangle, // Make it circular
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget childrenValueView() {
    return Container(
      height: 30.0,
      width: 40.0,
      decoration: BoxDecoration(
        border: Border.all(color: Palette.borderColor),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Align(
        alignment: Alignment.center,
        child: Text(
          "$children",
          style: regularTextStyle(Palette.textColor, true),
        ),
      ),
    );
  }

  Widget applyBtn() {
    return AppButton(
      text: context.localizations.apply,
      onPressed: () {
        widget.onPassengerCountChanged(adult, children);
        Navigator.pop(context);
      },
      minWidth: 80,
      height: 35,
    );
  }

  Widget resetData() {
    return GestureDetector(
      onTap: () {
        setState(() {
          adult = 0;
          children = 0;
        });
      },
      child: Text(
        "RESET",
        style: semiMediumTextStyle(Palette.red, true),
      ),
    );
  }
}
