import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillDetailResponse.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class NeaBillDetailsItemView extends StatelessWidget {
  final NeaPaymentDetails neaPaymentDetails;

  const NeaBillDetailsItemView({Key? key, required this.neaPaymentDetails}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              (neaPaymentDetails.description?.trim().isEmpty ?? true)
                  ? "Text is null or empty"
                  : neaPaymentDetails.description!.trim().split(RegExp(r'\s+')).last,
              textAlign: TextAlign.start,
              style: regularTextStyle(Palette.textColor, false),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "${AppLocalizations.of(context)!.currency} ${getNeaBillAmount(neaPaymentDetails.billAmount)}",
              textAlign: TextAlign.center,
              style: regularTextStyle(Palette.black, false),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "${neaPaymentDetails.status}(${getRebateOrFineAmount()})" ,
              textAlign: TextAlign.center,
              style: regularTextStyle(getStatusTextColor(), false),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "${AppLocalizations.of(context)!.currency} ${getNeaBillAmount(neaPaymentDetails.amount)}",
              textAlign: TextAlign.center,
              style: regularTextStyle(Palette.black, false),
            ),
          ),
        ],
      ),
    );
  }

  String getNeaBillAmount(String? amount) {
    double amt = double.parse(amount ?? "0.0");
    amt = amt / 100;
    return amt.toString();
  }

  double getRebateOrFineAmount() {
    try {
      /**
       * if difference amount (payableAmount - billAmount) is +ve --> then it's fine
       * else if -ve ----> then it's rebate
       */

      double payableAmount = double.parse(neaPaymentDetails.amount ?? "0.0");
      double billAmount = double.parse(neaPaymentDetails.billAmount ?? "0.0");
      double diffAmount = payableAmount - billAmount;
      return diffAmount / 100;
    } on Exception catch (e) {
      AppLog.e("NeaDetailItem", "error : ${e.toString()}");
      return 0.0;
    }
  }

  Color getStatusTextColor() {
    if ((neaPaymentDetails.status ?? "").toLowerCase() == "r") {
      return Palette.green;
    } else if ((neaPaymentDetails.status ?? "").toLowerCase() == "p") {
      return Palette.red;
    } else {
      return Palette.textColor;
    }
  }
}
