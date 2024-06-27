import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferPayResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';
import 'package:mbank_app_flutter/network/repository/AmountLimitRepository.dart';
import 'package:mbank_app_flutter/network/repository/FundTransferRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/amountLimit/AccountLimitView.dart';
import 'package:mbank_app_flutter/ui/amountLimit/bloc/AmountLimitBloc.dart';
import 'package:mbank_app_flutter/ui/amountLimit/bloc/AmountLimitEvent.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';

import '../../../configs/Strings.dart';
import '../../../network/ErrorHandler.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../network/base/ApiResponseState.dart';
import '../../../support/utils/dialogs/DialogManager.dart';
import '../../../support/utils/dialogs/LoadingDialog.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../bankBranch/SelectBranchView.dart';
import '../../beneficiary/SelectBeneficiaryView.dart';
import '../../custom/CustomEditTextField/AppTextField.dart';
import '../../transactionSuccessView/TransactionSuccessView.dart';
import '../../widgets/accounts/AccountSpinnerView.dart';
import 'bloc/FundTransferBloc.dart';
import 'bloc/FundTransferEvent.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String tag = "FundTransferView";

class FundTransferView extends StatefulWidget {
  const FundTransferView({Key? key}) : super(key: key);

  @override
  State<FundTransferView> createState() => _FundTransferViewState();
}

class _FundTransferViewState extends State<FundTransferView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider(create: (context) => FundTransferRepository()),
              RepositoryProvider(create: (context) => AmountLimitRepository()),
            ],
            child: MultiBlocProvider(providers: [
              BlocProvider<ValidationBloc>(
                  create: (context) => FundTransferBloc(
                      fundTransferRepository:
                          context.read<FundTransferRepository>())),

              // BlocProvider<RequestOtpBloc>(create: (context)=>FundTransferBloc(fundTransferRepository: context.read<FundTransferRepository>()))
              BlocProvider<PaymentBloc>(
                  create: (context) => FundTransferBloc(
                      fundTransferRepository:
                          context.read<FundTransferRepository>())),

              BlocProvider<AmountLimitBloc>(
                  create: (context) => AmountLimitBloc(
                      amountLimitRepository:
                          context.read<AmountLimitRepository>())),
            ], child: const FundTransferPage())),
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
  //BranchField show hide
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

  //String for input value
  String branchName = 'Select Branch';
  String accountHolderName = '';
  String accountNumber = '';
  String amountValue = '';
  String remarksValue = '';
  String otpReceived = '';

  // Text Controller
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountHolderController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  //Object data from Beneficiary
  late BeneficiaryResponseDetails selectedBeneficiary;

  //Object data from branch Selected
  late BankBranchResponseDetails bankBranchResponseDetails;

  //object of account limit
  late LimitResponseDetail limitResponseDetail;

  //branch selected from on click in branch field
  branchSelected(BankBranchResponseDetails data) {
    setState(() {
      bankBranchResponseDetails = data;
      branchName = bankBranchResponseDetails.name ?? "";
    });
  }

  void mPinReceived(String data) {
    AppLog.i(tag, "mPin on callback: $data");
    if (selectedBeneficiary != null) {
      context.read<PaymentBloc>().add(FundTransferPayment(
          selectedAccount.accountNumber.toString(),
          selectedBeneficiary.accountNumber!,
          selectedBeneficiary.bankBranchId!,
          selectedBeneficiary.name!,
          amountValue,
          data,
          remarksValue,
          otpReceived));
    } else {
      context.read<PaymentBloc>().add(FundTransferPayment(
          selectedAccount.accountNumber.toString(),
          bankBranchResponseDetails.branchCode! + accountNumber,
          bankBranchResponseDetails.id!,
          accountHolderName,
          amountValue,
          data,
          remarksValue,
          otpReceived));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppToolbarView(titleName: AppLocalizations.of(context)!.fundTransfer),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Palette.getBackgroundColorWithOpacity(),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    BlocListener<PaymentBloc, ApiResponseState>(
                      listener: (context, state) {
                        switch (state.status) {
                          case Status.loading:
                            LoadingDialog.show(context,
                                key: const ObjectKey("requesting topup.."));
                            break;
                          case Status.completed:
                            LoadingDialog.hide(context);
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              FundTransferPayResponse responseData = state.data;
                              String message = responseData.message ?? "";
                              String transId =
                                  responseData.detail!.transactionIdentifier ??
                                      "";

                              Map<String, String> data = {
                                "Service :": "Fund Transfer Payment",
                                "Transaction Id :": transId
                              };
                              return TransactionSuccessView(
                                data: data,
                                transactionId: transId,
                                message: message,
                              );
                            }));
                            break;

                          case Status.error:
                            LoadingDialog.hide(context);
                            Toastutils.showToast(state.exception.message);
                            ErrorHandler.handleError(state.exception);
                            break;

                          default:
                            LoadingDialog.hide(context);
                        }
                      },
                      child: mainFundTransferView(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mainFundTransferView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        // color: Palette.white,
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
              const SizedBox(height: 20),
              accountAndLimitView(),
              const SizedBox(height: 10),
              accountAndBeneficiaryView(),
              selectBranchField(),
              accountHolderNameField(),
              const SizedBox(height: 10),
              amountField(),
              const SizedBox(height: 10),
              remarksField(),
              proceedButton(),
              const SizedBox(height: 20)
            ],
          ),
        ),
      ),
    );
  }

  //proceed Button
  Widget proceedButton() {
    return BlocListener<ValidationBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
        } else if (state.status == Status.completed) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      PaymentAuthenticationView(onDataSave: mPinReceived)));
        } else if (state.status == Status.error) {
          DialogManager.showErrorDialog(
              title: "Error", description: "InValid data");
          LoadingDialog.hide(context);
          Toastutils.showToast(state.exception.message);
          ErrorHandler.handleError(state.exception);
        } else {}
      },
      child: GestureDetector(
        onTap: () {
          setState(() {
            //error
            accountHolderError =
                !nameValidation(accountHolderController.text.toString());
            accountNumberError = !accountNumberValidation(
                accountNumberController.text.toString());
            amountError = !amountValidation(amountController.text.toString());
            remarksError =
                !remarksValidation(remarksController.text.toString());
            if (!accountHolderError &&
                !accountNumberError &&
                !amountError &&
                !remarksError) {
              if (branchName == "Select Branch") {
                Toastutils.showToast("Branch not selected");
              } else {
                if (selectedBeneficiary != null) {
                  context.read<ValidationBloc>().add(FundTransferValidation(
                      selectedBeneficiary.accountNumber!
                          .replaceFirst(selectedBeneficiary.branchCode!, ""),
                      selectedBeneficiary.name!,
                      selectedBeneficiary.bankId!,
                      selectedBeneficiary.bankBranchId!));
                } else {
                  context.read<ValidationBloc>().add(FundTransferValidation(
                      accountNumber,
                      accountHolderName,
                      bankBranchResponseDetails.bankId!,
                      bankBranchResponseDetails.id!));
                }
              }
            } else {
              Toastutils.showToast('failed');
            }
          });
        },
        child: CustomProceedButton(
          titleName: AppLocalizations.of(context)!.fundTransfer,
        ),
      ),
    );
  }

  //validation method
  bool nameValidation(String name) {
    if (name.isEmpty) {
      nameErrorMsg = "Empty Name Field";
      return false;
    } else if (name.split(" ").length == 1) {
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

  Widget accountAndLimitView() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        accountSelectView(),
        informationIcon(),
      ],
    );
  }

  Widget accountAndBeneficiaryView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          accountNumberField(),
          selectBeneficiaryIcon(),
        ],
      ),
    );
  }

  //select Account View
  Widget accountSelectView() {
    return Flexible(
      child: SizedBox(
        height: 100,
        child: AccountSpinnerView(
          onAccountSelected: (AccountDetail accountDetails) {
            AppLog.i(tag, "on account selected: ${accountDetails.mainCode}");
            //setState(() {
            selectedAccount = accountDetails;
            selectedAccountError = false;
            //});
          },
        ),
      ),
    );
  }

//fields View
  Widget accountHolderNameField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: AppLocalizations.of(context)!.accountHolderName,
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
    return Flexible(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: AppTextField(
          label: AppLocalizations.of(context)!.destinationAccountNumber,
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
        ),
      ),
    );
  }

  Widget remarksField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: AppLocalizations.of(context)!.remarks,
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
        label: AppLocalizations.of(context)!.amount,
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
          setState(() {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => SelectBranchView(
                      bankBranchDetails: branchSelected,
                    )));
          });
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

  void onBeneficiarySelected(BeneficiaryResponseDetails beneficiary) {
    setState(() {
      if (beneficiary != null) {
        selectedBeneficiary = beneficiary;
        isSelectBranch = true;
        accountNumberController.text =
            selectedBeneficiary.accountNumber.toString().substring(3);
        accountHolderController.text = selectedBeneficiary.name.toString();
        branchName = selectedBeneficiary.bankBranchName.toString();
      }
    });
  }

  //Icons on click//
  Widget selectBeneficiaryIcon() {
    return GestureDetector(
      onTap: () {
        WidgetsBinding.instance.addPostFrameCallback((_){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => SelectBeneficiaryView(
                beneficiaryCallback: onBeneficiarySelected,
              ),
            ),
          );
        });

      },
      child: Icon(
        Icons.account_circle,
        color: Palette.primaryColor,
        size: 30,
      ),
    );
  }

  void showLimitDialog(BuildContext context, LimitResponse data) {
    limitResponseDetail = data.detail!;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AccountLimitView(limitResponseDetail: limitResponseDetail);
      },
    );
  }

  Widget informationIcon() {
    return BlocListener<AmountLimitBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
        } else if (state.status == Status.completed) {
          if (state.data != null) {
            showLimitDialog(context, state.data);
          }
        } else if (state.status == Status.error) {
          DialogManager.showErrorDialog(
              title: "Error", description: "InValid data");
          LoadingDialog.hide(context);
          Toastutils.showToast(state.exception.message);
          ErrorHandler.handleError(state.exception);
        } else {}
      },
      child: GestureDetector(
        onTap: () {
          context.read<AmountLimitBloc>().add(
                AmountLimitRequest(ProfileTypes.CustomerProfile,
                    selectedAccount.accountNumber!),
              );
        },
        child: const Icon(
          Icons.info_outline_rounded,
          size: 30,
          // color: Palette.black,
        ),
      ),
    );
  }
// Icons on Click
}
