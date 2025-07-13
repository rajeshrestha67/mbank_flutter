import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferPayResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferValidationResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AmountLimitRepository.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/network/repository/FundTransferRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/AccountLimitViewDialog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/bloc/FundTransferBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/bloc/FundTransferEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/LoanDetails.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coopBranch/bloc/coopBranchBloc.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coopBranch/bloc/coopBranchState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/SelectBranchView/SelectBranchView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/bloc/FundTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/model/AccountValidationPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';
import 'package:mbank_app_flutter/ui/MoreServices/beneficiary/SelectBeneficiaryView.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/bankTransferSuccessView/BankTransferSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

const String tag = "LoanPaymentView";

class LoanPaymentView extends StatefulWidget {
  final QPayMerchantDetails? qPayMerchantDetails;
  final LoanDetails loanDetail;
  final CustomerDetails? customerDetails;

  const LoanPaymentView({Key? key, this.qPayMerchantDetails, required this.loanDetail, required this.customerDetails}) : super(key: key);

  @override
  State<LoanPaymentView> createState() => _LoanPaymentViewState();
}

class _LoanPaymentViewState extends State<LoanPaymentView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider(create: (context) => FundTransferRepository()),
              RepositoryProvider(create: (context) => AmountLimitRepository()),
              RepositoryProvider<CoopBranchRepository>(create: (context) => CoopBranchRepository()),
            ],
            child: MultiBlocProvider(
                providers: [
                  BlocProvider<FundTransferBloc>(create: (context) => FundTransferBloc(fundTransferRepository: context.read<FundTransferRepository>())),
                  BlocProvider<CoopBranchBloc>(
                    create: (context) => CoopBranchBloc(
                      coopBranchRepository: context.read<CoopBranchRepository>(),
                    ) /*..add(CoopBranchDetailFetchEvent())*/,
                  ),
                ],
                child: LoanPaymentPage(
                  qPayMerchantDetails: widget.qPayMerchantDetails,
                  loanDetail: widget.loanDetail,
                  customerDetails: widget.customerDetails,
                ))),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }
}

class LoanPaymentPage extends StatefulWidget {
  final QPayMerchantDetails? qPayMerchantDetails;
  final LoanDetails? loanDetail;
  final CustomerDetails? customerDetails;

  const LoanPaymentPage({Key? key, this.qPayMerchantDetails, required this.loanDetail, required this.customerDetails}) : super(key: key);

  @override
  State<LoanPaymentPage> createState() => _LoanPaymentPageState();
}

class _LoanPaymentPageState extends State<LoanPaymentPage> {
  //BranchField show hide
  bool showBranchSelectorView = true;

  //account selected
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  String otpReceived = '';

  final formKey = GlobalKey<FormState>();
  final destinationAccountNumberKey = GlobalKey<FormFieldState>();
  final accountHoldersNameKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  // Text Controller
  TextEditingController destinationAccountNumberController = TextEditingController();
  TextEditingController accountHoldersNameController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  //Object data from Beneficiary
  BeneficiaryDetails? selectedBeneficiary;

  //Object data from branch Selected
  CoopBranchResponseDetails? selectedBranch;

  //object of account limit
  late LimitResponseDetail limitResponseDetail;
  late AppLocalizations localizations;

  List<CoopBranchResponseDetails> coopBranchList = [];

  //branch selected from on click in branch field
  branchSelected(CoopBranchResponseDetails data) {
    setState(() {
      selectedBranch = data;
    });
  }

  @override
  void initState() {
    super.initState();
    context.read<CoopBranchBloc>().add(CoopBranchDetailFetchEvent());

    if (widget.qPayMerchantDetails != null) {
      if (widget.qPayMerchantDetails!.accountDetails?.accountName != null) {
        accountHoldersNameController.text = widget.qPayMerchantDetails!.accountDetails?.accountName ?? "";
      }

      if (widget.qPayMerchantDetails!.accountDetails?.accountNumber != null) {
        destinationAccountNumberController.text = widget.qPayMerchantDetails!.accountDetails?.accountNumber ?? "";
      }
    }

    if (widget.customerDetails != null) {
      accountHoldersNameController.text = widget.customerDetails?.fullName ?? "";
    }

    if (widget.loanDetail != null) {
      amountController.text = getTotalPayable(widget.loanDetail);
      destinationAccountNumberController.text = widget.loanDetail?.accountNumber ?? "";
    }
  }

  String getTotalPayable(LoanDetails? loanDetails) {
    double totalAmount = 0;
    totalAmount += double.parse(loanDetails?.dueFine ?? "0");
    totalAmount += double.parse(loanDetails?.dueInterest ?? "0");
    totalAmount += double.parse(loanDetails?.dueInstallment ?? "0");
    totalAmount -= double.parse(loanDetails?.discount ?? "0");

    return totalAmount.toString();
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: SingleChildScrollView(
        child: MultiBlocListener(
          listeners: [
            BlocListener<FundTransferBloc, GlobalApiResponseState>(
              listener: (context, state) {
                if (state.status case GlobalApiStatus.loading) {
                  LoadingDialog.show(context, key: UniqueKey());
                } else if (state.status case GlobalApiStatus.completed) {
                  LoadingDialog.hide(context);

                  //Account Validation Success
                  if (state is AccountValidationSuccessState) {
                    FundTransferValidationResponse validationResponse = state.data;
                    showConfirmView(validationResponse);
                  }

                  //Otp Success
                  else if (state is OtpCheckSuccessState) {
                    OtpRequestResponse otpCheckResponse = state.data;
                    if (otpCheckResponse.detail?.otpRequired == true) {
                      // Navigate to OTP Verification View
                      Toastutils.showToast("show otp view");
                    } else {
                      navigateToAuthenticationView(true);
                    }
                  }

                  //Fund Transfer Success
                  else if (state is FundTransferPaymentSuccessState) {
                    FundTransferPayResponse response = state.data;
                    navigateToTransactionDetailView(response);
                  }
                } else if (state.status case GlobalApiStatus.error) {
                  LoadingDialog.hide(context);
                  ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                } else {
                  LoadingDialog.hide(context);
                }
              },
            ),
            BlocListener<CoopBranchBloc, GlobalApiResponseState>(
              listener: (context, state) {
                if (state.status case GlobalApiStatus.loading) {
                  LoadingDialog.show(context, key: UniqueKey());
                } else if (state.status case GlobalApiStatus.completed) {
                  LoadingDialog.hide(context);

                  //coop branch fetch success
                  if (state is CoopBranchFetchSuccessState) {
                    CoopBranchResponse coopBranchResponse = state.data;
                    coopBranchList = coopBranchResponse.details ?? [];
                    setBranch(coopBranchList);
                  }
                } else {
                  LoadingDialog.hide(context);
                  ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                }
              },
            ),
          ],
          child: mainFundTransferView(),
        ),
      ),
    );
  }

  Widget mainFundTransferView() {
    return Stack(children: [
      CurvedToolBar(titleName: "Loan Payment"),
      Padding(
        padding: const EdgeInsets.only(
          left: halfPadding,
          right: halfPadding,
          bottom: halfPadding,
          top: curvedToolbarBottomMargin,
        ),
        child: Card(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(cardRadius),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(padding),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
                    selectedAccount = accountDetails;
                    selectedAccountError = false;
                  }),
                  const SizedBox(height: margin),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      destinationAccountNumberField(),
                      const SizedBox(width: halfPadding),
                      selectBeneficiaryIcon(),
                    ],
                  ),
                  selectBranchField(),
                  const SizedBox(height: margin),
                  accountHolderNameField(),
                  const SizedBox(height: margin),
                  loanAmountDetails(widget.loanDetail),
                  const SizedBox(height: margin),
                  amountField(),
                  const SizedBox(height: margin),
                  remarksField(),
                  const SizedBox(height: margin),
                  proceedButton(),
                  const SizedBox(height: 20)
                ],
              ),
            ),
          ),
        ),
      ),
    ]);
  }

  Widget proceedButton() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            AccountValidationPojo pojo = AccountValidationPojo(
              destinationAccountNumberController.text.toString(),
              accountHoldersNameController.text.toString(),
              false,
              "destinationBankId",
              selectedBranch?.id.toString() ?? "",
            );

            context.read<FundTransferBloc>().add(FundTransferValidation(accountValidationPojo: pojo));
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (selectedBranch == null) {
      Toastutils.showToast("Please select branch");
      return false;
    }
    return true;
  }

  Widget destinationAccountNumberField() {
    return Flexible(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: AppTextField(
          label: AppLocalizations.of(context)!.destinationAccountNumber,
          keyboardType: TextInputType.text,
          maxLines: 1,
          controller: destinationAccountNumberController,
          formFieldKey: destinationAccountNumberKey,
          onChanged: (value) {
            setState(() {
              showBranchSelectorView = value.isNotEmpty ? true : false;
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return localizations.destinationAccountNumberIsRequired;
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget accountHolderNameField() {
    return AppTextField(
      label: AppLocalizations.of(context)!.accountHolderName,
      keyboardType: TextInputType.text,
      maxLines: 1,
      controller: accountHoldersNameController,
      key: accountHoldersNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.accountHoldersNameIsRequired;
        }
        return null;
      },
    );
  }

  Widget loanAmountDetails(LoanDetails? loanDetail) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                "Installment: ",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
            Expanded(
              child: Text(
                "${context.localizations.currency} ${loanDetail?.dueInstallment ?? "0"}",
                style: regularTextStyle(context.regularTextColor, false),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "Due Interest: ",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
            Expanded(
              child: Text(
                "${context.localizations.currency} ${loanDetail?.dueInterest ?? "0"}",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "Fine: ",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
            Expanded(
              child: Text(
                "${context.localizations.currency} ${loanDetail?.dueFine ?? "0"}",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "Rebate: ",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
            Expanded(
              child: Text(
                "${context.localizations.currency} ${loanDetail?.discount ?? "0"}",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "Total: ",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
            Expanded(
              child: Text(
                "${context.localizations.currency} ${getTotalPayable(widget.loanDetail)}",
                style: regularTextStyle(context.regularTextColor, true),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget amountField() {
    return AppTextField(
      label: AppLocalizations.of(context)!.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      formFieldKey: amountKey,
      maxLines: 1,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.amountIsRequired;
        }
        return null;
      },
    );
  }

  Widget remarksField() {
    return AppTextField(
      label: AppLocalizations.of(context)!.remarks,
      maxLines: 4,
      keyboardType: TextInputType.text,
      controller: remarksController,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          // return localizations.remarksIsRequired
          return "Remarks is required";
        }
        return null;
      },
    );
  }

  Widget selectBranchField() {
    return Visibility(
      visible: showBranchSelectorView,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => SelectBranchView(
                    bankBranchDetails: branchSelected,
                  )));
        },
        child: Column(
          children: [
            const SizedBox(height: margin),
            AppSpinner(title: selectedBranch?.name ?? "Select Branch"),
          ],
        ),
      ),
    );
  }

  void onBeneficiarySelected(BeneficiaryDetails beneficiary) {
    AppLog.i("fund transfer", "selected beneficiary: ${jsonEncode(beneficiary)}");
    AppLog.i("fund transfer", "coop branch list size: ${coopBranchList.length}");
    setState(() {
      selectedBeneficiary = beneficiary;
      showBranchSelectorView = true;
      destinationAccountNumberController.text = selectedBeneficiary?.accountNumber ?? "";
      accountHoldersNameController.text = selectedBeneficiary?.name ?? "";
      for (var branch in coopBranchList) {
        if (beneficiary.branchCode == branch.branchCode) {
          selectedBranch = branch;
          break;
        }
      }
    });
  }

  //Icons on click//
  Widget selectBeneficiaryIcon() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return SelectBeneficiaryView(
            beneficiaryCallback: onBeneficiarySelected,
          );
        }));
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
        return AccountLimitViewDialog(limitResponseDetail: limitResponseDetail);
      },
    );
  }

  Widget informationIcon() {
    return BlocListener<AmountLimitBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
        } else if (state.status == GlobalApiStatus.completed) {
          if (state.data != null) {
            showLimitDialog(context, state.data);
          }
        } else if (state.status == GlobalApiStatus.error) {
          DialogManager.showErrorDialog(title: "Error", description: "InValid data");
          LoadingDialog.hide(context);
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
        } else {}
      },
      child: GestureDetector(
        onTap: () {
          context.read<AmountLimitBloc>().add(
                AmountLimitRequest(ProfileTypes.CustomerProfile, selectedAccount.accountNumber!),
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

  void showConfirmView(FundTransferValidationResponse validationResponse) {
    String colorCode = "green";
    if (validationResponse.detail != null) {
      if (validationResponse.detail!.matchPercentage! > 90) {
        colorCode = "green";
      } else {
        colorCode = "red";
      }
    }

    Map<String, String> data = {"From Account": selectedAccount.accountNumber ?? "", "Service Type": "Same Bank", "Receiver's Account Number": destinationAccountNumberController.text.toString(), "Receiver's Name": accountHoldersNameController.text.toString(), "Branch": selectedBranch?.name ?? "", "Amount": "${localizations.currency} ${amountController.text.toString()}", "Remarks": remarksController.text.toString(), "colorCode": colorCode};

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: "${validationResponse.message}. Do you want to continue?",
        data: data,
        confirmed: checkOtpValidation,
      );
    }));
  }

  void checkOtpValidation(bool confirmed) {
    if (confirmed) {
      var otpRequestPojo = OtpRequestPojo("Fund_Transfer", "0", amountController.text.toString(), false);
      context.read<FundTransferBloc>().add(FundTransferOtpRequestEvent(otpRequestPojo));
    }
  }

  void navigateToAuthenticationView(bool confirmed) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
    );
  }

  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      if (selectedBeneficiary != null) {
        context.read<FundTransferBloc>().add(FundTransferPayment(selectedAccount.accountNumber.toString(), selectedBeneficiary?.accountNumber ?? "", selectedBeneficiary?.bankBranchId.toString() ?? "", selectedBeneficiary?.name ?? "", amountController.text.toString(), mPin, remarksController.text.toString(), otpReceived));
      } else {
        context.read<FundTransferBloc>().add(FundTransferPayment(selectedAccount.accountNumber.toString(), "${selectedBranch?.branchCode!}${destinationAccountNumberController.text.toString()}", selectedBranch?.id!.toString() ?? "", accountHoldersNameController.text.toString(), amountController.text.toString(), mPin, remarksController.text.toString(), otpReceived));
      }
    }
  }

  void navigateToTransactionDetailView(FundTransferPayResponse response) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = response.message ?? "";
      String transId = response.detail?.transactionIdentifier ?? "";

      DateTime now = DateTime.now();
      String formattedDate = DateFormat('EEE d MMM kk:mm:ss').format(now);

      Map<String, String> transactionData = {localizations.transactionId: transId, localizations.transactionTime: formattedDate, localizations.service: localizations.fundTransfer, localizations.transactionAmount: "${localizations.currency} ${amountController.text.toString()}", localizations.receiversAccountNumber: destinationAccountNumberController.text.toString(), localizations.initiator: selectedAccount.accountNumber ?? "", localizations.remarks: remarksController.text.toString()};

      return BankTransferSuccessView(
        transactionData: transactionData,
        transactionId: transId,
        message: message,
      );
    }));
  }

  void setBranch(List<CoopBranchResponseDetails> coopBranchList) {
    if (widget.qPayMerchantDetails != null && widget.qPayMerchantDetails?.accountDetails?.branchCode != null) {
      var branchCode = widget.qPayMerchantDetails?.accountDetails?.branchCode ?? "";
      for (var branch in coopBranchList) {
        if (branchCode == branch.branchCode) {
          setState(() {
            selectedBranch = branch;
            showBranchSelectorView = true;
          });
          break;
        }
      }
    }
  }
}
