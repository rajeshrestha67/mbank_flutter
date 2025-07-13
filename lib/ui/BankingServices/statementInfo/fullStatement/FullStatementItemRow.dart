import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/FullStatementResponseDetails.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';

class FullStatementItemRow extends StatefulWidget {
  final AccountStatementDtos accountStatement;

  const FullStatementItemRow({Key? key, required this.accountStatement}) : super(key: key);

  @override
  State<FullStatementItemRow> createState() => _FullStatementItemRowState();
}

class _FullStatementItemRowState extends State<FullStatementItemRow> {
  late AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(widget.accountStatement.remarks ?? "", style: regularTextStyle(Palette.textColor, false))),
              Text(widget.accountStatement.transactionDate ?? "", style: smallTextStyle(Palette.textColor)),
            ],
          ),
          const SizedBox(height: halfMargin),
          debitCreditView(),
          Text("${localizations.currency} ${widget.accountStatement.balance}", style: regularTextStyle(Palette.textColor, false)),
          const SizedBox(height: halfMargin),
          const DottedDivider(color: Colors.grey),
          const SizedBox(height: halfMargin),
        ],
      ),
    );
  }

  Widget debitCreditView() {
    return (widget.accountStatement.debit != null && widget.accountStatement.debit! > 0)
        ? Text("${localizations.currency} ${widget.accountStatement.debit}", style: regularTextStyle(Palette.red, true))
        : Text("${localizations.currency} ${widget.accountStatement.credit}", style: regularTextStyle(Palette.green, true));
  }
}
