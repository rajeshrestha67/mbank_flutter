import 'dart:async';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/Repository/LoadWalletInputViewRepository'
    '.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/bloc/LoadWalletInputViewBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/bloc/LoadWalletInputViewEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/bloc/LoadWalletInputViewState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponseDetails.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmDataView.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class LoadWalletInputView extends StatefulWidget {
  final LoadWalletResponseDetails loadWalletResponseDetails;
  QPayMerchantDetails? qPayMerchantDetails;
  LoadWalletInputView({Key? key, required this.loadWalletResponseDetails, this.qPayMerchantDetails}) : super(key: key);

  @override
  State<LoadWalletInputView> createState() => _LoadWalletInputViewState();
}

class _LoadWalletInputViewState extends State<LoadWalletInputView> {
  late LoadWalletResponseDetails loadWalletDetails;

  @override
  void initState() {
    super.initState();
    loadWalletDetails = widget.loadWalletResponseDetails;
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<LoadWalletInputRepository>(
                create: (context) => LoadWalletInputRepository(),
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<LoadWalletInputBloc>(
                  create: (context) => LoadWalletInputBloc(
                    loadWalletInputRepository: context.read<LoadWalletInputRepository>(),
                  ),
                ),
              ],
              child: LoadWalletSetupView(
                loadWalletDetails: loadWalletDetails,
                qPayMerchantDetails: widget.qPayMerchantDetails,
              ),
            )),
      ),
    );
  }
}

class LoadWalletSetupView extends StatefulWidget {
  final LoadWalletResponseDetails loadWalletDetails;
  QPayMerchantDetails? qPayMerchantDetails;

  LoadWalletSetupView({Key? key, required this.loadWalletDetails, this.qPayMerchantDetails}) : super(key: key);

  @override
  State<LoadWalletSetupView> createState() => _LoadWalletSetupViewState();
}

class _LoadWalletSetupViewState extends State<LoadWalletSetupView> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;
  bool walletNumberError = false;
  bool amountError = false;

  final formKey = GlobalKey<FormState>();
  final walletNumberKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  TextEditingController walletNumberController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  late AppLocalizations localizations;

  late LoadWalletResponseDetails loadWalletDetails;
  late DefaultResponse validationResponse;
  String? qrScanUserName;

  @override
  void initState() {
    super.initState();
    loadWalletDetails = widget.loadWalletDetails;
    if (widget.qPayMerchantDetails != null && widget.qPayMerchantDetails?.walletId != null) {
      walletNumberController.text = widget.qPayMerchantDetails?.walletId ?? "";
      qrScanUserName = widget.qPayMerchantDetails?.name ?? "";
    }
  }

  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<LoadWalletInputBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          // Ensure state.data is of type DefaultResponse for validation
          if (state is ValidationApiSuccessState<DefaultResponse>) {
            final responseData = state.data;
            if (responseData != null) {
              showConfirmView(responseData);
              validationResponse = responseData;
            }
          } else if (state is PaymentApiSuccessState<DefaultResponse>) {
            final responseData = state.data;
            if (responseData != null) {
              navigateToTransactionSuccessView(responseData);
            }
          }
        } else {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!); // Handle error properly
          }
        }
      },
      child: formView(),
    );
  }

  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: loadWalletDetails.name),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: SingleChildScrollView(child: inputFormView()),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
            selectedAccount = accountDetails;
            selectedAccountError = false;
          }),
          const SizedBox(height: margin),
          walletNumberView(),
          const SizedBox(height: margin),
          amountView(),
          const SizedBox(height: margin),
          remarksField(),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }

  Widget proceedBtn() {
    return AppButton(
      text: localizations.proceed,
      onPressed: () {
        if (validateData()) {
          context.read<LoadWalletInputBloc>().add(
                LoadWalletInputValidationRequest(
                  walletNumber: walletNumberController.text.toString(),
                  amount: amountController.text.toString(),
                  walletId: (loadWalletDetails.id ?? 0).toString(),
                  remarks: remarksController.text.toString(),
                ),
              );
        }
      },
      // ),
    );
  }

  void showConfirmView(DefaultResponse validationResponse) {
    final String userName = (validationResponse.detail_CustomerName != null &&
        validationResponse.detail_CustomerName!.isNotEmpty)
        ? validationResponse.detail_CustomerName!
        : (qrScanUserName ?? "");
    Map<String, String> data = {
      "Service Name": loadWalletDetails.name ?? "",
      "Account Number": selectedAccount.accountNumber ?? "",
      "Amount": "${localizations.currency} ${amountController.text.toString()}",
      if (userName != "") "Customer Name": userName,
      "Customer Id": walletNumberController.text.toString(),
      "Remarks": remarksController.text.toString()};

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: validationResponse.message ?? "",
        data: data,
        confirmed: proceedToAuthorization,
      );
    }));
  }

  void proceedToAuthorization(bool confirmed) {
    if (confirmed) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
      );
    }
  }

  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      context.read<LoadWalletInputBloc>().add(
            LoadWalletInputPaymentRequest(
              walletNumber: walletNumberController.text,
              amount: amountController.text,
              walletId: (loadWalletDetails.id ?? 0).toString(),
              remarks: remarksController.text,
              accountNumber: selectedAccount.accountNumber ?? "",
              validationIdentifier: validationResponse.detail_ValidationIdentifier ?? "",
            ),
          );
    }
  }

  bool validateData() {
    final amountText = amountController.text;
    final amount = double.tryParse(amountText);
    final minAmount = loadWalletDetails.minAmount ?? 0;
    final maxAmount = loadWalletDetails.maxAmount ?? 0;

    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (loadWalletDetails.descTwoFixedLength == true) {
      if (remarksController.text.toString().length > (loadWalletDetails.descTwoMaxLength ?? 0)) {
        Toastutils.showToast("Remarks should be less than ${loadWalletDetails.descTwoMaxLength ?? 0} text.");
        return false;
      }
    }
    if (amount != null) {
      if (minAmount != 0 && maxAmount != 0) {
        if (amount < minAmount || amount > maxAmount) {
          Toastutils.showToast(
            "Amount must be between $minAmount and $maxAmount",
          );
          return false;
        }
      } else if (minAmount != 0 && amount < minAmount) {
        Toastutils.showToast("Amount cannot be less than $minAmount");
        return false;
      } else if (maxAmount != 0 && amount > maxAmount) {
        Toastutils.showToast("Amount cannot be greater than $maxAmount");
        return false;
      }
      if (loadWalletDetails.name == "IMEPay") {
        if (amount < 100) {
          Toastutils.showToast("Cannot load amount less then 100}");
          return false;
        }
      }
    }

    return true;
  }

  Widget walletNumberView() {
    return AppTextField(
      label: "Wallet Id",
      keyboardType: TextInputType.text,
      controller: walletNumberController,
      maxLines: 1,
      formFieldKey: walletNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Wallet id";
        }
        return null;
      },
    );
  }

  Widget amountView() {
    return AppTextField(
      label: localizations.amount,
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

  Widget remarksField() {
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
  navigateToTransactionSuccessView(DefaultResponse response) {
    final String userName = (validationResponse.detail_CustomerName != null &&
        validationResponse.detail_CustomerName!.isNotEmpty)
        ? validationResponse.detail_CustomerName!
        : (qrScanUserName ?? "");
    String message = response.message ?? "";
    String transId = response.details_TransactionIdentifier ?? "";
    Map<String, String> data = {'Transaction Id': transId,
      'Service Name': "${loadWalletDetails.name}",
      'Service To': walletNumberController.text.toString(),
      if (userName != "") "Customer Name": userName,
      'Amount':  "${localizations.npr} ${amountController.text.toString()}",
      'Remarks': remarksController.text.toString(),
    };
    navigateToPage(context, TransactionSuccessView(
      data: data,
      transactionId: transId,
      message: message,
    ));
  }
}
