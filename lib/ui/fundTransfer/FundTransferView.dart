import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';

import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../support/utils/extensions/AppLog.dart';
import '../custom/CustomEditTextField/AppTextField.dart';
import '../custom/CustomEditTextField/CustomRemarksTextField.dart';
import '../topUp/MobileTopUpView.dart';
import '../widgets/accounts/AccountSpinnerView.dart';
import '../beneficiary/SelectBeneficiaryView.dart';
import 'SelectBranchView.dart';

class FundTransferView extends StatefulWidget {
  const FundTransferView( {Key? key}) : super(key: key);

  @override
  State<FundTransferView> createState() => _FundTransferViewState();
}

class _FundTransferViewState extends State<FundTransferView> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FundTransferPage(),
        // child: MultiRepositoryProvider(
        //   providers: [
        //
        //   ],
        // ),
      ),
    );
  }

}
class FundTransferPage extends StatefulWidget {
  const FundTransferPage({Key? key}) : super(key: key);

  @override
  State<FundTransferPage> createState() => _FundTransferPageState();
}

class _FundTransferPageState extends State<FundTransferPage> {
  bool isSelectBranch = false;

  //account selected
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;


  //bool for error
  bool accountHolderError = false;
  bool accountNumberError = false;
  bool amountError = false;
  bool remarksError = false;

  //string error msg
  String nameErrorMsg = "";
  String accountNumberErrorMsg = "";

  String branchName = 'Select Branch';
  String accountHolderName = '';
  String accountNumber = '';
  String amountValue = '';
  String remarksValue = '';

  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountHolderController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  //branch selected from on click in branch field
  branchSelected(String data) {
    branchName = data;
  }


  // data received from beneficiary view
  _accountHolderName(String data) {
    accountHolderName = data;
    accountHolderController.text = accountHolderName;
    isSelectBranch = true;
  }

  _accountNumber(String data) {
    accountNumber = data;
    accountNumberController.text = accountNumber;
  }

  _selectedBranch(String data) {
    isSelectBranch=true;
    branchName = data;
  }

  // data received from beneficiary view
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery
          .of(context)
          .size
          .height,
      width: MediaQuery
          .of(context)
          .size
          .width,
      color: Palette.getBackgroundColorWithOpacity(),
      child: Column(
        children: [
          const AppToolbarView(
            titleName: Strings.fundTransfer,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [mainFundTransferView()],
              ),
            ),
          ),
        ],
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
              const SizedBox(
                height: 20,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: SizedBox(
                      height: 100,
                      child: accountSelectView(),
                    ),
                  ),
                  informationIcon(),

                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: SizedBox(
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: accountNumberField()
                      ),
                    ),

                    selectBeneficiaryIcon(),

                  ],
                ),
              ),
              selectBranchField(),
              accountHolderNameField(),
              const SizedBox(
                height: 10,
              ),
              amountField(),

              const SizedBox(
                height: 10,
              ),

              remarksField(),
              proceedButton(),

              const SizedBox(
                height: 20,
              )
            ],
          ),
        ),
      ),
    );
  }

  //proceed Button
  Widget proceedButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          accountHolderError =
          !nameValidation(accountHolderController.text.toString());
          accountNumberError =
          !accountNumberValidation(accountNumberController.text.toString());
          amountError = !amountValidation(amountController.text.toString());
          remarksError = !remarksValidation(remarksController.text.toString());

          // if(branchName=="Select Branch"){
          if (!accountHolderError && !accountNumberError && !amountError &&
              !remarksError) {
            if (branchName == "Select Branch") {
              Toastutils.showToast("Branch not selected");
            } else {
              Toastutils.showToast('success');
            }
          }
          else {
            Toastutils.showToast('failed');
          }
          // }

        });
      },
      child: const CustomProceedButton(
        titleName: Strings.fundTransfer,
      ),
    );
  }


  //validation method
  bool nameValidation(String name) {
    if (name.isEmpty) {
      nameErrorMsg = "Empty Name Field";
      return false;
    } else if (name
        .split(" ")
        .length == 1) {
      nameErrorMsg = "Enter Full Name";
      return false;
    } else {
      return true;
    }
  }

  bool accountNumberValidation(String accountNumber) {
    if (accountNumber.isEmpty) {
      accountNumberErrorMsg = "Empty Account Number Field";
      return false;
    } else {
      return true;
    }
  }

  bool amountValidation(String amount) {
    if (amount.isEmpty) {
      return false;
    } else {
      return true;
    }
  }

  bool remarksValidation(String remarks) {
    if (remarks.isEmpty) {
      return false;
    } else {
      return true;
    }
  }


  //select Account View
  Widget accountSelectView() {
    return AccountSpinnerView(
      onAccountSelected: (AccountDetail accountDetails) {
        AppLog.i(
            tag, "on account selected: ${accountDetails.mainCode}");
        //setState(() {
        selectedAccount = accountDetails;
        selectedAccountError = false;
        //});
      },
    );
  }


//fields View
  Widget accountHolderNameField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: Strings.accountHolderName,
        keyboardType: TextInputType.text,
        maxLines: 1,
        controller: accountHolderController,
        hasError: accountHolderError,
        errorText: accountHolderError ? nameErrorMsg : "",
        onChanged: (value) {
          accountHolderName = value;
          setState(() {
            accountHolderError = false;
          });
        },
      ),
    );
  }

  Widget accountNumberField() {
    return AppTextField(
      label: Strings.destinationAccountNumber,
      keyboardType: TextInputType.text,
      maxLines: 1,
      controller: accountNumberController,
      hasError: accountNumberError,
      errorText: accountNumberError ? "Empty account Account Number" : "",
      onChanged: (value) {
        setState(() {
          accountNumberError = false;
          accountNumber = value;
          if (accountNumber.isNotEmpty) {
            isSelectBranch = true;
          } else if (accountNumber.isEmpty) {
            isSelectBranch = false;
          }
        });
      },
    );
  }

  Widget remarksField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),


      child: AppTextField(
        label: Strings.remarks,
        maxLines: 4,
        keyboardType: TextInputType.text,
        controller: remarksController,
        hasError: remarksError,
        errorText: remarksError ? "Empty Remarks input" : "",
        onChanged: (value) {
          remarksValue = value;
          setState(() {
            remarksError = false;
          });
        },
      ),
    );
  }

  Widget amountField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: Strings.amount,
        keyboardType: TextInputType.number,
        controller: amountController,
        hasError: amountError,
        maxLines: 1,
        errorText: amountError ? "Empty amount input" : "",
        onChanged: (value) {
          amountValue = value;
          setState(() {
            amountError = false;
          });
        },
      ),
    );
  }

  Widget selectBranchField() {
    return Visibility(
      visible: isSelectBranch,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
              SelectBranchView(onBranchSeleted: branchSelected,)));
        },
        child: Padding(
          padding: const EdgeInsets.all(halfMargin),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(4),
              ),
              color: Palette.white,
              border: Border.all(
                color: Palette.grey,
                width: 1,
              ),
            ),
            child: Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        branchName,
                        maxLines: 1,
                        style: const TextStyle(
                          fontFamily: Strings.fontFamily,

                          fontSize: smallTextSize,
                        ),

                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                    width: 20,
                    child: Icon(
                      Icons.arrow_drop_down,
                      size: 20,
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Field

  //Icons on click//
  Widget selectBeneficiaryIcon() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) =>
                BeneficiaryPage(
                  onAccountHolderName: _accountHolderName,
                  onAccountNumber: _accountNumber,
                  onBranch: _selectedBranch,)));
      },
      child: const Icon(
        Icons.account_circle,
        color: Palette.primaryColor,
        size: 30,
      ),
    );
  }

  Widget informationIcon() {
    return const Icon(
      Icons.info_outline_rounded,
      size: 30,
      color: Palette.black,
    );
  }
// Icons on Click

}



