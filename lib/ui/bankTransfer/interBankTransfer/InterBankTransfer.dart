import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/BankListView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/widgets/AmountChip.dart';

import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../widgets/accounts/AccountSpinnerView.dart';

const String tag = "InterBankTransfer";

class InterBankTransfer extends StatefulWidget {
  const InterBankTransfer({Key? key}) : super(key: key);

  @override
  State<InterBankTransfer> createState() => _InterBankTransferState();
}

class _InterBankTransferState extends State<InterBankTransfer> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;
  bool destinationAccountNumberError = false;
  bool accountHoldersNameError = false;
  bool amountError = false;

  final formKey = GlobalKey<FormState>();
  final destinationAccountKey = GlobalKey<FormFieldState>();
  final accountHoldersNameKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();

  TextEditingController accountHoldersNameController = TextEditingController();
  TextEditingController destinationAccountNumberController =
      TextEditingController();
  TextEditingController amountController = TextEditingController();

  int amountTappedIndex = -1;

  BankDetails? selectedBankDetails;

  late AppLocalizations localizations;
  CustomerDetails? customerDetails;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return SafeArea(
      child: Stack(children: [
        CurvedToolBar(titleName: AppLocalizations.of(context)!.bankTransfer),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Container(
            color: Palette.getBackgroundColorWithOpacity(),
            child: Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(cardRadius)),
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        AccountSpinnerView(
                          onAccountSelected: (AccountDetail accountDetails) {
                            AppLog.i(tag,
                                "on account selected: ${accountDetails.mainCode}");
                            //setState(() {
                            selectedAccount = accountDetails;
                            selectedAccountError = false;
                            //});
                          },
                        ),
                        const SizedBox(height: margin * 1.5),
                        selectBankView(),
                        const SizedBox(height: margin),
                        destinationAccountHolderView(),
                        const SizedBox(height: margin),
                        accountHoldersName(),
                        const SizedBox(height: margin),
                        amountView(),
                        const SizedBox(height: margin),
                        amountList(),
                        const SizedBox(height: margin),
                        proceedBtn(),

                        /*RecentTransactionView(
                          recentTransactionPojo: RecentTransactionPojo(
                              serviceOf: "",
                              hasAssociatedId: false,
                              hasCategoryId: false,
                              associatedId: 0,
                              categoryId: 0),
                        )*/
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        )
      ]),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            Toastutils.showToast("data validated");
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    if (selectedBankDetails == null) {
      Toastutils.showToast("Please select bank");
      return false;
    }
    return true;
  }

  Widget selectBankView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return BankListView(
                bankDetailsResult: bankDetailsResult,
              );
            }));
          },
          child: AppSpinner(
              title: selectedBankDetails?.bankName ??
                  AppLocalizations.of(context)!.selectBank),
        ),
        /*Visibility(
            visible: (selectedBankDetails == null),
            child: const Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                "Please select destination bank",
                style: TextStyle(color: Palette.red),
              ),
            ))*/
      ],
    );
  }

  void bankDetailsResult(BankDetails bankDetails) {
    setState(() {
      this.selectedBankDetails = bankDetails;
    });
  }

  Widget destinationAccountHolderView() {
    return AppTextField(
      label: AppLocalizations.of(context)!.destinationAccountNumber,
      keyboardType: TextInputType.text,
      controller: destinationAccountNumberController,
      maxLines: 1,
      formFieldKey: destinationAccountKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.destinationAccountNumberIsRequired;
        }
        return null;
      },
    );
  }

  Widget accountHoldersName() {
    return AppTextField(
      label: AppLocalizations.of(context)!.accountHolderName,
      keyboardType: TextInputType.text,
      controller: accountHoldersNameController,
      maxLines: 1,
      formFieldKey: accountHoldersNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.accountHoldersNameIsRequired;
        }
        return null;
      },
    );
  }

  Widget amountView() {
    return AppTextField(
      label: AppLocalizations.of(context)!.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      hasError: amountError,
      maxLines: 1,
      formFieldKey: amountKey,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.amountIsRequired;
        }
        return null;
      },
      onChanged: (value) {},
    );
  }

  Widget amountList() {
    List<String> amountList = ["100", "200", "500", "1000", "2000", "5000"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
          itemCount: amountList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return AmountChip(
              amount: amountList[index],
              index: index,
              tappedIndex: amountTappedIndex,
              onTap: (index) {
                setState(() {
                  amountTappedIndex = index;
                });
              },
            );
          }),
    );
  }

  getCustomerDetails() async {
    CustomerDetails? customerDetails =
        await SharedPreferenceManager.getCustomerDetails();
    setState(() {
      this.customerDetails = customerDetails;
    });
    //return customerDetails;
  }
}
