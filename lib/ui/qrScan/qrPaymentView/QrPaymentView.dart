import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrPayload.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentBloc.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/repository/QrPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/QrEtellerPaymentPojo.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QrEtellerPaymentResponse.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class QrPaymentView extends StatefulWidget {
  final QrPayload qrPayload;

  const QrPaymentView({Key? key, required this.qrPayload}) : super(key: key);

  @override
  State<QrPaymentView> createState() => _QRScanSuccessViewState();
}

class _QRScanSuccessViewState extends State<QrPaymentView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider(
              create: (context) => QrPaymentRepository(),
            )
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<QrPaymentBloc>(
                create: (context) => QrPaymentBloc(
                  repository: context.read<QrPaymentRepository>(),
                ),
              ),
            ],
            child: QrPayment(qrPayload: widget.qrPayload),
          ),
        ),
      ),
    );
  }
}

class QrPayment extends StatefulWidget {
  final String TAG = "QrPayment";
  final QrPayload qrPayload;

  const QrPayment({Key? key, required this.qrPayload}) : super(key: key);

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

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<QrPaymentBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is QrPaymentApiSuccessState) {}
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

  formView() {
    return Container(
      color: Palette.getBackgroundColorWithOpacity(),
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          CurvedToolBar(titleName: "Qr Payment"),
          Padding(
            padding: const EdgeInsets.only(
                left: padding,
                right: padding,
                bottom: padding,
                top: curvedToolbarBottomMargin),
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
                shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.all(Radius.circular(cardRadius))),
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
                        widget.qrPayload.name ?? "",
                        style: semiMediumTextStyle(Palette.textColor, true),
                      )),
                      const SizedBox(height: halfPadding),
                      Center(
                          child: Text(
                        widget.qrPayload.mobileNumber ?? "",
                        style: regularTextStyle(Palette.textColor, true),
                      )),
                      Center(
                          child: Text(
                        widget.qrPayload.email ?? "",
                        style: regularTextStyle(Palette.textColor, true),
                      )),
                      const SizedBox(height: 20),
                      AccountSpinnerView(
                          onAccountSelected: (AccountDetail accountDetails) {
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

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            showConfirmView();
          }
        });
  }

  void showConfirmView() {
    Map<String, String> data = {
      "From Account": selectedAccount.accountNumber ?? "",
      "Receiver's Name": widget.qrPayload.name,
      localizations.mobileNumber: widget.qrPayload.mobileNumber,
      localizations.email: widget.qrPayload.email,
      localizations.amount:
          "${localizations.currency} ${amountController.text.toString()}",
      localizations.remarks: remarksController.text.toString()
    };

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: "",
        data: data,
        confirmed: proceedToAuthorization,
      );
    }));
  }

  void proceedToAuthorization(bool confirmed) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
    );
  }

  void mPinAuthenticated(String mPin) {
    QrEtellerPaymentPojo qrETellerPaymentPojo = QrEtellerPaymentPojo(
        widget.qrPayload.code,
        selectedAccount.accountNumber ?? "",
        amountController.text.toString(),
        remarksController.text.toString());
    context
        .read<QrPaymentBloc>()
        .add(QrETellerPaymentEvent(mPin, qrETellerPaymentPojo));
  }

  bool validateData() {
    /**
     * this validates all text form fields
     */
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }

  navigateToTransactionSuccessView(QrEtellerPaymentResponse responseData) {
    // Navigator.push(context, MaterialPageRoute(builder: (context) {
    //   String message = responseData.message ?? "";
    //   String transId = responseData.details?.transactionIdentifier.toString() ?? "";
    //   Map<String, String> data = {
    //     localizations.transactionIdentifier: transId,
    //     'Service Name': "Qr Payment",
    //     'Service To': widget.qrPayload.name,
    //     localizations.amount:
    //         "${localizations.currency} ${amountController.text.toString()}",
    //     'Remarks': remarksController.text.toString()
    //   };
    //   return TransactionSuccessView(
    //     data: data,
    //     transactionId: transId,
    //     message: message,
    //   );
    // }));
  }
}
