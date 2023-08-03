import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

class AmountChip extends StatefulWidget {
  final String amount;

  const AmountChip({Key? key, required this.amount}) : super(key: key);

  @override
  State<AmountChip> createState() => _AmountChipState();
}

class _AmountChipState extends State<AmountChip> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: halfPadding),
      child: Container(
          height: 50,
          width: 100,
          decoration: border(Palette.primaryColor),
          child: Center(
            child: Text(
              widget.amount,
              style: const TextStyle(
                color: Palette.textColor,
              ),
            ),
          )),
    );
  }
}
