import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/BankListView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/widgets/AmountChip.dart';

import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../recentTransaction/RecentTransactionView.dart';
import '../../recentTransaction/RecentTransactionPojo.dart';
import '../../widgets/accounts/AccountSpinnerView.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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

  TextEditingController accountHoldersNameController = TextEditingController();
  TextEditingController destinationAccountNumberController =
      TextEditingController();
  TextEditingController amountController = TextEditingController();

  int amountTappedIndex = -1;

  BankDetails? bankDetails;

  @override
  Widget build(BuildContext context) {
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
        )
      ]),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: "Proceed",
        onPressed: () {
          Toastutils.showToast("proceed btn clicked");
        });
  }

  Widget selectBankView() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return BankListView(
            bankDetailsResult: bankDetailsResult,
          );
        }));
      },
      child: AppSpinner(
          title: bankDetails?.bankName ??
              AppLocalizations.of(context)!.selectBank),
    );
  }

  void bankDetailsResult(BankDetails bankDetails) {
    setState(() {
      this.bankDetails = bankDetails;
    });
  }

  Widget destinationAccountHolderView() {
    return AppTextField(
      label: AppLocalizations.of(context)!.destinationAccountNumber,
      keyboardType: TextInputType.text,
      controller: destinationAccountNumberController,
      hasError: destinationAccountNumberError,
      errorText: destinationAccountNumberError
          ? AppLocalizations.of(context)!.destinationAccountNumberError
          : "",
      onChanged: (value) {},
      maxLines: 1,
    );
  }

  Widget accountHoldersName() {
    return AppTextField(
        label: AppLocalizations.of(context)!.accountHolderName,
        keyboardType: TextInputType.text,
        controller: accountHoldersNameController,
        hasError: accountHoldersNameError,
        errorText: accountHoldersNameError
            ? AppLocalizations.of(context)!.accountHoldersNameErrorMsg
            : "",
        onChanged: (value) {},
        maxLines: 1);
  }

  Widget amountView() {
    return AppTextField(
        label: AppLocalizations.of(context)!.amount,
        keyboardType: TextInputType.number,
        controller: amountController,
        hasError: amountError,
        errorText:
            amountError ? AppLocalizations.of(context)!.amountEmptyMsg : "",
        onChanged: (value) {},
        maxLines: 1);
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
}
