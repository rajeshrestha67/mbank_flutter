import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

import '../../configs/Palette.dart';
import 'ConfirmDataItem.dart';

class ConfirmView extends StatefulWidget {
  final String title;
  final String message;
  final Map<String, String> data;
  final Function(bool) confirmed;

  const ConfirmView({required Key? key, required this.title, required this.message, required this.data, required this.confirmed}) : super(key: key);

  @override
  State<ConfirmView> createState() => _ConfirmViewState();
}

class _ConfirmViewState extends State<ConfirmView> {
  late AppLocalizations localization;

  @override
  Widget build(BuildContext context) {
    localization = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Stack(children: [
          CurvedToolBar(titleName: localization.confirmYourPaymentDetails),
          Padding(
            padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: detailView(),
          ),
        ]),
      ),
    );
  }

  Widget detailView() {
    String colorCode = widget.data['colorCode'] ?? "green";

    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
        child: Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: margin),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    String key = widget.data.keys.elementAt(index);
                    return ConfirmDataItem(title: key, detail: "${widget.data[key]}");
                  }),
              const SizedBox(height: margin),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.message,
                  style: regularTextStyle(colorCode == "green" ? Palette.green : Palette.red, false),
                ),
              ),
              const SizedBox(height: margin),
              Column(
                children: [
                  AppButton(
                      text: localization.cancel,
                      buttonStyle: ButtonStyleEnum.stroke,
                      onPressed: () {
                        Navigator.pop(context);
                      }),
                  const SizedBox(height: margin),
                  AppButton(
                      text: localization.proceed,
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.confirmed(true);
                      }),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
