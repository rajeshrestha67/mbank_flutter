import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/TrafficPaymentItemViews.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficBloc.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficEvent.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficState.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/repository/TrafficRepository.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficPaymentPojo.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class TrafficPaymentView extends StatefulWidget {
  final TrafficPaymentPojo trafficPaymentPojo;
  const TrafficPaymentView({super.key, required this.trafficPaymentPojo});

  @override
  State<TrafficPaymentView> createState() => _TrafficPaymentViewState();
}

class _TrafficPaymentViewState extends State<TrafficPaymentView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<TrafficRepository>(
              create: (context) => TrafficRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<TrafficBloc>(
                create: (context) => TrafficBloc(
                  trafficRepository: context.read<TrafficRepository>(),
                ),
              ),
            ],
            child:  TrafficPaymentViews(trafficPaymentPojo: widget.trafficPaymentPojo,),
          ),
        ),
      ),
    );
  }
}
class TrafficPaymentViews extends StatefulWidget {
  final TrafficPaymentPojo trafficPaymentPojo;
  const TrafficPaymentViews({super.key,  required this.trafficPaymentPojo});

  @override
  State<TrafficPaymentViews> createState() => _TrafficPaymentViewsState();
}

class _TrafficPaymentViewsState extends State<TrafficPaymentViews> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrafficBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is TrafficPaymentSuccessState<DefaultResponse>) {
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
        CurvedToolBar(titleName: widget.trafficPaymentPojo.service?.service ?? ""),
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
    final details = widget.trafficPaymentPojo.trafficBillDetails?.hashResponse;
    Map<String, String> data = {
      'Customer Name:': details?.customerName ?? "",
      'Biller Code:': details?.billerCode ?? "",
      'Amount:': details?.formattedFinalAmount ?? "",
      'Charge:': "${context.localizations.npr} ${details?.charge ?? ""}",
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
              return TrafficPaymentItemViews(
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
    final addNewHashMap = Map<String, String>.from(widget.trafficPaymentPojo.trafficBillDetails?.hashMapResponse ?? {});
    addNewHashMap["fiscalYearValue"] = widget.trafficPaymentPojo.fiscalYearValue ?? "";
    addNewHashMap["fiscalYear"] = widget.trafficPaymentPojo.fiscalYear ?? "";
    addNewHashMap["province"] = widget.trafficPaymentPojo.province ?? "";
    addNewHashMap["district"] = widget.trafficPaymentPojo.district ?? "";
    addNewHashMap["chitNumber"] = widget.trafficPaymentPojo.chitNumber ?? "";
    addNewHashMap["mPin"] = mPin;
    TrafficPaymentPojo paymentPojo = TrafficPaymentPojo(
      hashResponse: addNewHashMap,
    );
    context.read<TrafficBloc>().add(RequestTrafficPaymentEvent(
        serviceIdentifier: widget.trafficPaymentPojo.service?.uniqueIdentifier ?? "",
        accountNo: selectedAccount.accountNumber ?? "",
        trafficPaymentPojo: paymentPojo

    ));
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.details_TransactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.trafficPaymentPojo.service?.service ?? "",
        context.localizations.transactionId: responseData.transactionIdentifier ?? "",
        context.localizations.amount: widget.trafficPaymentPojo.trafficBillDetails?.hashResponse
      ?.formattedFinalAmount ?? "",
        context.localizations.remarks: widget.trafficPaymentPojo.trafficBillDetails?.hashResponse?.remarks ?? ""
      };

      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
