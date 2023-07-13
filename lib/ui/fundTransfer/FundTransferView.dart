import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';

import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../support/utils/extensions/AppLog.dart';
import '../custom/CustomEditTextField/CustomEditTextField.dart';
import '../custom/CustomEditTextField/CustomRemarksTextField.dart';
import '../topUp/MobileTopUpView.dart';
import '../widgets/accounts/AccountSpinnerView.dart';
import 'SelectBeneficiaryView.dart';

const String tag = "FundTransferView";

class FundTransferView extends StatefulWidget {
  const FundTransferView({Key? key}) : super(key: key);

  @override
  State<FundTransferView> createState() => _FundTransferViewState();
}

class _FundTransferViewState extends State<FundTransferView> {
  bool isSelectBranch = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              const AppToolbarView(
                titleName: Strings.fundTransfer,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [mainFundTransferView(), Text('data')],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainFundTransferView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: Palette.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('data'),
              const SizedBox(
                height: 20,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: SizedBox(
                      height: 100,
                      child: AccountSpinnerView(
                        onAccountSelected: (AccountDetail accountDetails) {
                          AppLog.i(tag,
                              "on account selected: ${accountDetails.mainCode}");
                        },
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.info_outline_rounded,
                    size: 30,
                    color: Palette.black,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: SizedBox(
                        height: 60,
                        width: MediaQuery.of(context).size.width,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                if (value.length == 1) {
                                  isSelectBranch = true;
                                } else if (value.isEmpty) {
                                  isSelectBranch = false;
                                }
                              });
                            },
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Palette.primaryColor)),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Palette.primaryColor),
                              ),
                              labelText: Strings.destinationAccountNumber,
                              isDense: true,
                              labelStyle: TextStyle(
                                  fontSize: 12, color: Palette.primaryColor),
                              hintText: Strings.destinationAccountNumber,
                              hintStyle: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontFamily: "OpenSans",
                                fontWeight: FontWeight.w300,
                              ),
                              // hintText: widget.hintText,
                            ),
                            keyboardType: TextInputType.text,
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.singleLineFormatter
                            ],
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => SelectBeneficiaryView()));
                      },
                      child: Icon(
                        Icons.account_circle,
                        color: Palette.primaryColor,
                        size: 30,
                      ),
                    )
                  ],
                ),
              ),
              Visibility(
                visible: isSelectBranch,
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Container(
                    margin: EdgeInsets.all(8),
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(6),
                      ),
                      color: Palette.white,
                      border: Border.all(
                        color: Colors.black,
                        width: 0.1,
                      ),
                    ),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Select Branch',
                            style: TextStyle(),
                          ),
                        )),
                  ),
                ),
              ),
              CustomEditTextField(
                  labelName: Strings.destinationAccountNumber,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  isPassword: false,
                  hintText: Strings.destinationAccountNumber),
              CustomEditTextField(
                  labelName: Strings.accountHolderName,
                  keyboardType: TextInputType.text,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.singleLineFormatter
                  ],
                  isPassword: false,
                  hintText: Strings.accountHolderName),
              CustomEditTextField(
                  labelName: Strings.amount,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  isPassword: false,
                  hintText: "Enter the amount"),
              const CustomRemarksTextField(
                labelName: Strings.remarks,
              ),
              CustomProceedButton(
                titleName: Strings.fundTransfer,
              ),
              const SizedBox(
                height: 20,
              )
            ],
          ),
        ),
      ),
    );
  }
}
