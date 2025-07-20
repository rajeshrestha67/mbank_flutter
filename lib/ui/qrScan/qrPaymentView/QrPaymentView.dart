import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrPayload.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrScanPojo.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentBloc.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/repository/QrPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/QrEtellerPaymentPojo.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QrEtellerPaymentResponse.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class QrPaymentView extends StatefulWidget {
  final QrScanPojo qrScanPojo;

  QrPaymentView({Key? key,  required this.qrScanPojo}) : super(key: key);

  @override
  State<QrPaymentView> createState() => _QRScanSuccessViewState();
}

class _QRScanSuccessViewState extends State<QrPaymentView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider(create: (context) => QrPaymentRepository()),
            RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<QrPaymentBloc>(create: (context) => QrPaymentBloc(repository: context.read<QrPaymentRepository>())),
              BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())),
            ],
            child: QrPayment(qrScanPojo: widget.qrScanPojo),
          ),
        ),
      ),
    );
  }
}

class QrPayment extends StatefulWidget {
  final String TAG = "QrPayment";
  final QrScanPojo qrScanPojo;

  QrPayment({Key? key, required this.qrScanPojo}) : super(key: key);

  @override
  State<QrPayment> createState() => _QrPaymentState();
}

class _QrPaymentState extends State<QrPayment> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  final formKey = GlobalKey<FormState>();
  final amountKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  late AppLocalizations localizations;

  CustomerDetails? customerDetails;

  String? otp;

  @override
  void initState() {
    super.initState();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return MultiBlocListener(
      listeners: [
        BlocListener<QrPaymentBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: UniqueKey());
            } else if (state.status == GlobalApiStatus.completed) {
              LoadingDialog.hide(context);
              if (state is QrETellerApiSuccessState<QrEtellerPaymentResponse>) {
                final response = state.data;
                if (response != null) {
                  String message = response.message ?? "";
                  String transId = response.details?.transactionIdentifier.toString() ?? "";
                  navigateToTransactionSuccessView(message,transId);
                }
              }
              if (state is QrPaymentApiSuccessState<DefaultResponse>) {
                final response = state.data;
                if (response != null) {
                  String message = response.message ?? "";
                  String transId = response.transactionIdentifier ?? "";
                  navigateToTransactionSuccessView(message,transId);
                }
              }
              // otp check success state
              if (state is QPayCheckOtpSuccessState) {
                OtpRequestResponse otpCheckResponse = state.data;
                if (otpCheckResponse.detail?.otpRequired == true) {
                  navigateToVerificationView();
                } else {
                  proceedToAuthorization(true);
                }
              }
            } else {
              LoadingDialog.hide(context);
              if (state.exception != null) {
                ErrorHandler.handleError(state.exception!); // Handle error properly
              }
            }
          },
        ),
        customerDetailBlocListener(),
      ],
      child: formView(),
    );
  }

  BlocListener customerDetailBlocListener() {
    return BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.completed:
            if (state is FetchCustomerDetailFromDbSuccessState) {
              customerDetails = state.data;
            }
            break;

          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
    );
  }

  formView() {
    return Container(
      color: Palette.getBackgroundColorWithOpacity(),
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          CurvedToolBar(titleName: "Qr Payment"),
          Padding(
            padding: const EdgeInsets.only(left: padding, right: padding, bottom: padding, top: curvedToolbarBottomMargin),
            child: inputFormView(),
          )
        ],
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
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(cardRadius))),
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
                        widget.qrScanPojo.name ?? "",
                        style: semiMediumTextStyle(Palette.textColor, true),
                            textAlign: TextAlign.center,
                      )),
                      const SizedBox(height: halfPadding),
                      Center(
                          child: Text(
                        widget.qrScanPojo.mobileNumber ?? "",
                        style: regularTextStyle(Palette.textColor, true),
                      )),
                      Center(
                          child: Text(
                        widget.qrScanPojo.email ?? "",
                        style: regularTextStyle(Palette.textColor, true),
                      )),
                      const SizedBox(height: 20),
                      AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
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
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            showConfirmView();
          }
        });
  }

  void navigateToVerificationView() async {
    final otp = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationView(onOtpVerified: (otp) {
          this.otp = otp;
        }),
      ),
    );
    if (otp != null) {
      proceedToAuthorization(true);
    }
  }
  void showConfirmView() {
    Map<String, String> data = {
      "From Account": selectedAccount.accountNumber ?? "",
      "Receiver's Name": widget.qrScanPojo.name ?? "",
      (widget.qrScanPojo.isEteller ?? false) ? localizations.mobileNumber : "Merchant Id": widget.qrScanPojo.mobileNumber ?? "",
      if (widget.qrScanPojo.isEteller ?? false) localizations.email: widget.qrScanPojo.email ?? "",
      localizations.amount: "${localizations.currency} ${amountController.text.toString()}",
      localizations.remarks: remarksController.text.toString(),
    };
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: "",
        data: data,
        confirmed: (widget.qrScanPojo.isEteller ?? false) ? proceedToOtpVerification : proceedQrPaymentToAuthorization,
      );
    }));
  }

  void proceedToOtpVerification(bool confirmed) {
    if (confirmed) {
      //e-teller qr
      AppLog.i(widget.TAG, "detail: ${jsonEncode(customerDetails)}");
      AppLog.i(widget.TAG, "data: ${customerDetails?.isEtellerEnabled}");
      var isEtellerEnabled = customerDetails?.isEtellerEnabled ?? "N";

      if (customerDetails != null && isEtellerEnabled.toUpperCase() == "Y") {
        //check otp validation
        var otpRequestPojo = OtpRequestPojo("Eteller", "0", amountController.text.toString(), false);
        context.read<QrPaymentBloc>().add(CheckOtpRequiredEvent(otpRequestPojo: otpRequestPojo));
      } else {
        proceedToAuthorization(confirmed);
      }
    }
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
    QrEtellerPaymentPojo qrETellerPaymentPojo = QrEtellerPaymentPojo(
      accountNumber: selectedAccount.accountNumber ?? "",
      remarks: remarksController.text.toString(),
      amount: amountController.text.toString(),
      merchantCode: widget.qrScanPojo.code ?? "",
      otp: otp ?? "",
    );
    context.read<QrPaymentBloc>().add(QrETellerPaymentEvent(mPin, qrETellerPaymentPojo));
  }
  void proceedQrPaymentToAuthorization(bool confirmed) {
    if (confirmed) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: qrPaymentMPinAuthenticated)),
      );
    }
  }

  void qrPaymentMPinAuthenticated(String mPin) {
    QrEtellerPaymentPojo qrETellerPaymentPojo = QrEtellerPaymentPojo(
      accountNumber: selectedAccount.accountNumber ?? "",
      remarks: remarksController.text.toString(),
      amount: amountController.text.toString(),
      merchantCode: widget.qrScanPojo.code ?? "",
    );
    context.read<QrPaymentBloc>().add(qPayMerchantPaymentEvent(mPin, qrETellerPaymentPojo));
  }

  navigateToTransactionSuccessView(String msgs, String transactionIdentifier) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = msgs;
      String transId = transactionIdentifier;
      Map<String, String> data = {
        localizations.transactionIdentifier: transId,
        'Service Name': "Qr Payment",
        'Service To': widget.qrScanPojo.name ?? "",
        localizations.amount:
        "${localizations.currency} ${amountController.text.toString()}",
        'Remarks': remarksController.text.toString()
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
