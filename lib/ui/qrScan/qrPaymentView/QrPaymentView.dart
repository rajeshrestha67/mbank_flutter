import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrPayload.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class QrPaymentView extends StatefulWidget {
  final QrPayload qrPayload;

  const QrPaymentView({Key? key, required this.qrPayload}) : super(key: key);

  @override
  State<QrPaymentView> createState() => _QRScanSuccessViewState();
}

class _QRScanSuccessViewState extends State<QrPaymentView> {
  final String TAG = "QrPaymentView";

  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  final formKey = GlobalKey<FormState>();
  final amountKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  late AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Stack(
            children: [
              CurvedToolBar(titleName: "Qr Payment"),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        top: curvedToolbarBottomMargin,
                        left: padding,
                        right: padding,
                        bottom: padding),
                    child: Card(
                      shape: const RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(cardRadius))),
                      child: Padding(
                        padding: const EdgeInsets.all(padding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 40),
                            Image.asset(
                              'assets/images/img_coop_logo.png',
                              height: 30,
                              width: 30,
                            ),
                            const SizedBox(height: 20),
                            Center(
                                child: Text(
                              widget.qrPayload.name ?? "",
                              style: regularTextStyle(Palette.textColor, true),
                            )),
                            const SizedBox(height: 20),
                            AccountSpinnerView(onAccountSelected:
                                (AccountDetail accountDetails) {
                              selectedAccount = accountDetails;
                              selectedAccountError = false;
                            }),
                            const SizedBox(height: padding),
                            amountTextField(),
                            const SizedBox(height: padding),
                            remarksTextField(),
                            const SizedBox(height: padding),
                            AppButton(text: "Proceed", onPressed: () {}),
                          ],
                        ),
                      ),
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

  Widget amountTextField() {
    return AppTextField(
      label: localizations.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      maxLines: 1,
      formFieldKey: amountKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.amountIsRequired;
        }
        return null;
      },
    );
  }

  Widget remarksTextField() {
    return AppTextField(
      label: localizations.remarks,
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 1,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Remarks is required";
        }
        return null;
      },
    );
  }
}
