import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanePaniBloc.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/Repository/KhanepaniRepository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/KuklPaymentViewItemViews.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/KuklPojo.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class KuklPaymentView extends StatelessWidget {
  final KuklPojo kuklPojo;
  const KuklPaymentView({super.key, required this.kuklPojo});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<KhanepaniRepository>(create: (context) => KhanepaniRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<KhanepaniBloc>(
                  create: (context) => KhanepaniBloc(
                    khanepaniRepository: context.read<KhanepaniRepository>(),
                  ),
                )
              ],
              child: KuklPaymentViews(kuklPojo: kuklPojo,),
            )),
      ),
    );
  }
}
class KuklPaymentViews extends StatefulWidget {
  final KuklPojo kuklPojo;
  const KuklPaymentViews({super.key, required this.kuklPojo});

  @override
  State<KuklPaymentViews> createState() => _KuklPaymentViewsState();
}

class _KuklPaymentViewsState extends State<KuklPaymentViews> {
  TextEditingController remarksController = TextEditingController();
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;
  bool remarksError = false;
  final formKey = GlobalKey<FormState>();
  final remarksKey = GlobalKey<FormFieldState>();
  String? finalAmount;
  String? type;

  @override
  Widget build(BuildContext context) {
    return BlocListener<KhanepaniBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is KuklPaymentApiSuccessState<DefaultResponse>) {
            final response = state.data;
            if (response != null) {
              navigateToTxnSuccessView(response);
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!);
          }
        }
      },
      child: formView(),
    );
  }
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName:  "${widget.kuklPojo.service?.service ?? ""} Details"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Column(
              children: [
                Flexible(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: SingleChildScrollView(
                        child: inputFormView(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    final details = widget.kuklPojo.kuklInquiryDetail;
    if (details?.boardAmount != null){
      type = "board Payment";
      finalAmount = (details?.boardAmount ?? 0).toString();
    }else{
      type = "kukl Payment";
      double amt = (details?.amount ?? 0) + (details?.penalty ?? 0);
      finalAmount = amt.toString();
    }

    Map<String, String> data = {
      'Customer Name:':  details?.customerName ?? "",
      'Address:':  details?.address ?? "",
      'Area Number:':   details?.areaNumber ?? "",
      'Bill Month:':  details?.billMonth ?? "",
      'Customer Code:':   details?.customerCode ?? "",
      'Customer Number:': details?.customerNo ?? "",
      'Penalty:':   (details?.penalty ?? 0).toString(),
      'Amount:':   (details?.amount ?? 0).toString(),
    };
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccountSpinnerView(
            onAccountSelected: (AccountDetail accountDetails) {
              //setState(() {
              selectedAccount = accountDetails;
              selectedAccountError = false;
              //});
            },
          ),
          const SizedBox(height: halfPadding,),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              String key = data.keys.elementAt(index);
              return KuklPaymentViewItemViews(
                  title: key, detail: "${data[key]}");
            },
          ),
          const SizedBox(height: halfPadding,),
          amountView(),
          const SizedBox(height: halfPadding,),
          proceedBtn()
        ],
      ),
    );
  }
  Widget amountView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // Card background color
        // border: Border.all(
        //   width: 1,
        //   color: Colors.black, // Optional: border
        // ),
        borderRadius: BorderRadius.circular(8), // Optional: rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1), // Shadow color
            blurRadius: 6, // Softness of the shadow
            offset: const Offset(0, 3), // Horizontal and vertical offset
          ),
        ],
      ),
      padding: const EdgeInsets.all(halfPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Amount"),
          Row(
            children: [
              const Text("Total Paying Amount:"),
              const SizedBox(width: extraHalfPadding,),
              Text("${context.localizations.npr} $finalAmount",
                style: semiMediumTextStyle(Palette.textColor, false),),
            ],
          ),
        ],
      ),
    );
  }
  Widget customerNumberField() {
    return AppTextField(
      label: context.localizations.remarks,
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 1,
      hasError: remarksError,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.remarks;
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
        text: context.localizations.proceed,
        onPressed: () async {
          if (validateData()) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
            );
          }
        }
    );
  }
  void mPinAuthenticated(String mPin) {
    context.read<KhanepaniBloc>().add(KuklPaymentRequest(
          type: type ?? "",
          amount: finalAmount ?? "",
          sessionInfo: widget.kuklPojo.kuklInquiryDetail?.hashMappedResponse,
          customerType: widget.kuklPojo.customerType ?? "",
          customercode: widget.kuklPojo.customerInputCode ?? "",
          mPin: mPin,
          accountNo: selectedAccount.accountNumber ?? "",
          counter: widget.kuklPojo.counter ?? "",
        ));
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.transactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.kuklPojo.service?.service ?? "",
        context.localizations.transactionId: transId,
        'Customer Name': widget.kuklPojo.kuklInquiryDetail?.customerName ?? "",
        'Customer Code': widget.kuklPojo.kuklInquiryDetail?.customerCode ?? "",
        'Customer Number': widget.kuklPojo.kuklInquiryDetail?.customerNo ?? "",
        'Area Number': widget.kuklPojo.kuklInquiryDetail?.areaNumber ?? "",
        context.localizations.amount: "${context.localizations.npr} $finalAmount",
        'Remarks': remarksController.text,
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
