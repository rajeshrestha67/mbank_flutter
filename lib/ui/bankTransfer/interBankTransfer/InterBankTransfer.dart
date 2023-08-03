import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/widgets/AmountChip.dart';

import '../../../configs/Strings.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../recentTransaction/RecentTransaction.dart';
import '../../recentTransaction/RecentTransactionPojo.dart';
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

  TextEditingController accountHoldersNameController = TextEditingController();
  TextEditingController destinationAccountNumberController =
      TextEditingController();
  TextEditingController amountController = TextEditingController();

  int amountTappedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppToolbarView(titleName: Strings.realTimeBankTransfer),
      body: SafeArea(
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
                    RecentTransaction(
                      recentTransactionPojo: RecentTransactionPojo(
                          serviceOf: "",
                          hasAssociatedId: false,
                          hasCategoryId: false,
                          associatedId: 0,
                          categoryId: 0),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget selectBankView() {
    return AppSpinner(title: Strings.selectBank);
  }

  Widget destinationAccountHolderView() {
    return AppTextField(
        label: Strings.destinationAccountNumber,
        keyboardType: TextInputType.text,
        controller: destinationAccountNumberController,
        hasError: destinationAccountNumberError,
        errorText: destinationAccountNumberError
            ? Strings.destinationAccountNumberError
            : "",
        onChanged: (value) {},
        maxLines: 1);
  }

  Widget accountHoldersName() {
    return AppTextField(
        label: Strings.accountHolderName,
        keyboardType: TextInputType.text,
        controller: accountHoldersNameController,
        hasError: accountHoldersNameError,
        errorText:
            accountHoldersNameError ? Strings.accountHoldersNameErrorMsg : "",
        onChanged: (value) {},
        maxLines: 1);
  }

  Widget amountView() {
    return AppTextField(
        label: Strings.amount,
        keyboardType: TextInputType.number,
        controller: amountController,
        hasError: amountError,
        errorText: amountError ? Strings.amountEmptyMsg : "",
        onChanged: (value) {},
        maxLines: 1);
  }

  Widget amountList() {
    List<String> amountList = ["100", "200", "500", "1000", "2000", "5000"];
    return SizedBox(
      height: 50,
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
