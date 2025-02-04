import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../configs/Palette.dart';
import '../custom/appToolbar/AppToolbar.dart';
import '../decoration/Styles.dart';
import 'ConfirmDataItem.dart';

class ConfirmDataView extends StatefulWidget {
  final String title;
  final Map<String, String> data;
  final Function(bool) confirmed;

  const ConfirmDataView(
      {required Key? key,
      required this.title,
      required this.data,
      required this.confirmed})
      : super(key: key);

  @override
  State<ConfirmDataView> createState() => _ConfirmDataViewState();
}

class _ConfirmDataViewState extends State<ConfirmDataView> {
  late AppLocalizations localization;

  @override
  Widget build(BuildContext context) {
    localization = AppLocalizations.of(context)!;
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(margin),
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              const SizedBox(height: margin),
              Text(
                localization.confirmYourPaymentDetails,
                style: mediumTextStyle(Palette.black, false),
              ),
              const SizedBox(height: margin),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    String key = widget.data.keys.elementAt(index);
                    return ConfirmDataItem(
                        title: key, detail: "${widget.data[key]}");
                  }),
              const SizedBox(height: margin),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  localization.doYouWantToContinue,
                  style: regularTextStyle(Palette.textColor, false),
                ),
              ),
              const SizedBox(height: margin),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      localization.cancel,
                      style: regularTextStyle(Palette.grey, true),
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      widget.confirmed(true);
                    },
                    child: Text(
                      localization.continue_,
                      style: regularTextStyle(Palette.primaryColor, true),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
