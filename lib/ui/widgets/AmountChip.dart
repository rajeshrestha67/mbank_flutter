import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';

class AmountChip extends StatefulWidget {
  final String amount;
  final int index;
  final int tappedIndex;
  final Function(int) onTap;

  const AmountChip({
    Key? key,
    required this.amount,
    required this.index,
    required this.tappedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  State<AmountChip> createState() => _AmountChipState();
}

class _AmountChipState extends State<AmountChip> {
  bool isTapped = false;

  @override
  Widget build(BuildContext context) {
    bool isTapped = widget.index == widget.tappedIndex;
    return InkWell(
      onTap: () {
        widget.onTap(widget.index);
        // widget.onTap();
      },
      child: Padding(
        padding: const EdgeInsets.only(right: halfPadding),
        child: Container(
            height: 50,
            width: 100,
            decoration: (isTapped)
                ? borderWithColor(Palette.primaryColor)
                : border(Palette.primaryColor),
            child: Center(
              child: Text(
                widget.amount,
                style: TextStyle(
                  color: (isTapped) ? Palette.white : Palette.textColor,
                ),
              ),
            )),
      ),
    );
  }
}
