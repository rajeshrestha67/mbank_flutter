import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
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
              Padding(
                padding: const EdgeInsets.only(
                    left: padding,
                    right: padding,
                    bottom: padding,
                    top: curvedToolbarBottomMargin),
                child: inputFormView(),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget inputFormView() {
    return SingleChildScrollView(
      child: Form(
          key: formKey,
          child: Column(
            children: [
              Card(
                shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.all(Radius.circular(cardRadius))),
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),
                      Image(
                          height: 40,
                          image: AssetImage(
                            '${AssetsManager.getAssetFilePath()}img_bank_banner.png',
                          )),
                      const SizedBox(height: 20),
                      Center(
                          child: Text(
                        widget.qrPayload.name ?? "",
                        style: semiMediumTextStyle(Palette.textColor, true),
                      )),
                      const SizedBox(height: halfPadding),
                      Center(
                          child: Text(
                        widget.qrPayload.mobileNumber ?? "",
                        style: regularTextStyle(Palette.textColor, true),
                      )),
                      Center(
                          child: Text(
                        widget.qrPayload.email ?? "",
                        style: regularTextStyle(Palette.textColor, true),
                      )),
                      const SizedBox(height: 20),
                      AccountSpinnerView(
                          onAccountSelected: (AccountDetail accountDetails) {
                        selectedAccount = accountDetails;
                        selectedAccountError = false;
                      }),
                      const SizedBox(height: padding),
                      amountTextField(),
                      const SizedBox(height: padding),
                      remarksTextField(),
                      const SizedBox(height: padding),
                      proceedBtn()
                    ],
                  ),
                ),
              )
            ],
          )),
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

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            Toastutils.showToast("Hit api");
          }
        });
  }

  bool validateData() {
    /**
     * this validates all text form fields
     */
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
}

class QrPayment extends StatefulWidget {
  const QrPayment({super.key});

  @override
  State<QrPayment> createState() => _QrPaymentState();
}

class _QrPaymentState extends State<QrPayment> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
