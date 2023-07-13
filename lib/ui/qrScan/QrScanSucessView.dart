import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../configs/Strings.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../support/utils/extensions/AppLog.dart';
import '../custom/CustomEditTextField/CustomEditTextField.dart';
import '../custom/appToolbar/DefaultToolBar.dart';
import '../custom/customButton/CustomProceedButton.dart';
import '../topUp/MobileTopUpView.dart';
import '../widgets/accounts/AccountSpinnerView.dart';

const tag = "QRScanSuccessView";

class QRScanSuccessView extends StatefulWidget {
  const QRScanSuccessView({Key? key}) : super(key: key);

  @override
  State<QRScanSuccessView> createState() => _QRScanSuccessViewState();
}

class _QRScanSuccessViewState extends State<QRScanSuccessView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              const DefaultToolBar(
                titleName: 'QR Payment 1',
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(14))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Image.asset(
                        'assets/images/img_coop_logo.png',
                        height: 30,
                        width: 30,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      const Center(
                          child: Text(
                        'Fonpay Pasal name',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      )),
                      const SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        height: 100,
                        child: AccountSpinnerView(
                          onAccountSelected: (AccountDetail accountDetails) {
                            AppLog.i(tag,
                                "on account selected: ${accountDetails.mainCode}");
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomEditTextField(
                          labelName: Strings.amount,
                          keyboardType: TextInputType.number,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          isPassword: false,
                          hintText: "Enter Amount"),
                      CustomEditTextField(
                          labelName: Strings.remarks,
                          keyboardType: TextInputType.text,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.singleLineFormatter
                          ],
                          isPassword: false,
                          hintText: "Enter Remarks"),
                      const CustomProceedButton(
                        titleName: Strings.proceed,
                      ),
                      SizedBox(
                        height: 20,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
