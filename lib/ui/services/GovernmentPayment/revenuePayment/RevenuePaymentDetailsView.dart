import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/RevenuePaymentItemViews.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/bloc/RevenuePaymentState.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/bloc/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/bloc/revenuePayment_bloc.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/model/GovernmentRevenuePaymentPojo.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/model/GovernmentRevenueResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class RevenuePaymentDetailsView extends StatefulWidget {
  final GovernmentRevenuePaymentPojo governmentRevenuePaymentPojo;
  final GovernmentRevenueResponseDetails? revenueResponseDetails;
  const RevenuePaymentDetailsView({super.key, required this.revenueResponseDetails, required this.governmentRevenuePaymentPojo});

  @override
  State<RevenuePaymentDetailsView> createState() => _RevenuePaymentDetailsViewState();
}

class _RevenuePaymentDetailsViewState extends State<RevenuePaymentDetailsView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<GovernmentRevenueRepository>(
              create: (context) => GovernmentRevenueRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<RevenuePaymentBloc>(
                create: (context) => RevenuePaymentBloc(
                  governmentRevenueRepository: context.read<GovernmentRevenueRepository>()),
              ),
            ],
            child: RevenuePaymentDetailsViewPage(governmentRevenuePaymentPojo: widget.governmentRevenuePaymentPojo,
              revenueResponseDetails: widget
              .revenueResponseDetails,
            ),
          ),
        ),
      ),
    );
  }
}

class RevenuePaymentDetailsViewPage extends StatefulWidget {
  final GovernmentRevenuePaymentPojo governmentRevenuePaymentPojo;
  final GovernmentRevenueResponseDetails? revenueResponseDetails;
  const RevenuePaymentDetailsViewPage({super.key, required this.governmentRevenuePaymentPojo,required this.revenueResponseDetails});

  @override
  State<RevenuePaymentDetailsViewPage> createState() => _RevenuePaymentDetailsViewPageState();
}

class _RevenuePaymentDetailsViewPageState extends State<RevenuePaymentDetailsViewPage> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<RevenuePaymentBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is RevenuePaymentSuccessState<DefaultResponse>) {
            final response = state.data;
            if (response != null) {
              navigateToTxnSuccessView(response);
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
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
        CurvedToolBar(titleName: widget.governmentRevenuePaymentPojo.service?.service ?? ""),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Column(
              children: [
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                  child: Padding(
                    padding: const EdgeInsets.all(padding),
                    child: SingleChildScrollView(child: inputFormView()),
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
    final details = widget.revenueResponseDetails?.hashResponse;
    Map<String, String> data = {
      'Customer Name:': details?.customerName ?? "",
      'Biller Code:': details?.billerCode ?? "",
      'Bank Name:': details?.bankName ?? "",
      'Office Code:': details?.officeCode ?? "",
      'Amount:': "${context.localizations.npr} ${details?.amount ?? ""}",
      'Charge:': "${context.localizations.npr} ${details?.serviceCharge ?? ""}",
      'Total Amount:': "${context.localizations.npr} ${details?.totalAmount ?? ""}",
      'Remarks:': details?.remarks ?? "",
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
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
        Flexible(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              String key = data.keys.elementAt(index);
              return RevenuePaymentItemViews(
                  title: key, detail: "${data[key]}");
            },
          ),
        ),
        const SizedBox(height: halfPadding,),
        proceedBtn()
      ],
    );
  }
  Widget proceedBtn() {
    return AppButton(
        text: context.localizations.proceed,
        onPressed: () async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
          );
        }
    );
  }
  void mPinAuthenticated(String mPin) {
    final addNewHashMap = Map<String, String>.from(widget.revenueResponseDetails?.hashMapResponse ?? {});
    addNewHashMap["voucherCode"] = widget.governmentRevenuePaymentPojo.voucherCode ?? "";
    GovernmentRevenuePaymentPojo revenuePaymentPojo = GovernmentRevenuePaymentPojo(
      hashResponse: addNewHashMap,
    );
    context.read<RevenuePaymentBloc>().add(GovRevenuePaymentEvent(
        govRevenuePaymentPojo: revenuePaymentPojo,
        serviceIdentifier: widget.governmentRevenuePaymentPojo.service?.uniqueIdentifier ?? "",
        accountNumber: selectedAccount.accountNumber ?? "",
        amount: widget.revenueResponseDetails?.hashResponse?.amount ?? "",
        mPin: mPin));
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.transactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.governmentRevenuePaymentPojo.service?.service ?? "",
        context.localizations.transactionId: responseData.transactionIdentifier ?? "",
        context.localizations.amount: "${context.localizations.npr} ${widget.revenueResponseDetails?.hashResponse?.amount ?? ""}"
      };

      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
