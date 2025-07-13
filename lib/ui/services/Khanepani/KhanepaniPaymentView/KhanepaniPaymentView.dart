import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmDataItem.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/KhanePaniBillResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/KhanepaniPaymentBloc.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/KhanepaniPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/KhanepaniPaymentState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/Repository/KhanepaniPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class KhanepaniPaymentView extends StatefulWidget {
  final KhanepaniBillResponseDetails billDetails;
  final String counter;

  const KhanepaniPaymentView({Key? key, required this.billDetails, required this.counter}) : super(key: key);

  @override
  State<KhanepaniPaymentView> createState() => _KhanepaniPaymentViewState();
}

class _KhanepaniPaymentViewState extends State<KhanepaniPaymentView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<KhanepaniPaymentRepository>(create: (context) => KhanepaniPaymentRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<KhanepaniPaymentBloc>(
                  create: (context) => KhanepaniPaymentBloc(
                    khanepaniPaymentRepository: context.read<KhanepaniPaymentRepository>(),
                  ),
                )
              ],
              child: KhanepaniPaymentViews(
                billDetails: widget.billDetails,
                counter: widget.counter,
              ),
            )),
      ),
    );
  }
}

class KhanepaniPaymentViews extends StatefulWidget {
  final KhanepaniBillResponseDetails billDetails;
  final String counter;

  const KhanepaniPaymentViews({Key? key, required this.billDetails, required this.counter}) : super(key: key);

  @override
  State<KhanepaniPaymentViews> createState() => _KhanepaniPaymentViewsState();
}

class _KhanepaniPaymentViewsState extends State<KhanepaniPaymentViews> {
  late AppLocalizations localizations;
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;
  late final double totalPayableDues;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Stack(
      children: [
        CurvedToolBar(titleName: "Khanepani Details"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin, left: padding, right: padding),
          child: BlocListener<KhanepaniPaymentBloc, GlobalApiResponseState>(
            listener: (context, state) {
              if (state.status == GlobalApiStatus.loading) {
                LoadingDialog.show(context, key: UniqueKey());
              } else if (state.status == GlobalApiStatus.completed) {
                LoadingDialog.hide(context);
                if (state is KhanepaniPaymentApiSuccessState<DefaultResponse>) {
                  final responseData = state.data;
                  if (responseData != null) {
                    navigateToSuccesView(responseData);
                  }
                }
              } else if (state.status == GlobalApiStatus.error) {
                LoadingDialog.hide(context);
                if (state.exception != null) {
                  ErrorHandler.handleError(state.exception!); // Handle error properly
                }
              }
            },
            child: Container(
              height: MediaQuery.of(context).size.height,
              child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Padding(padding: const EdgeInsets.all(halfPadding),
                      child: detailView()
                  )
              ),
            ),
          ),
        ),
      ],
    );
  }

  void navigateToSuccesView(DefaultResponse response) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = response.message ?? "";
      String transId = response.transactionIdentifier ?? "";
      Map<String, String> data = {
        'Transaction Id': transId,
        'Service Name': "Khanepani",
        'Service To': widget.billDetails.customerCode ?? "",
        'Amount': totalPayableDues.toString(),
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }

  Widget detailView() {
    Map<String, String> data = {
      "Customer Code": widget.billDetails.customerCode ?? "",
      "Customer name": widget.billDetails.customerName ?? "",
      "Address": widget.billDetails.address ?? "",
      "Mobile Number": widget.billDetails.mobileNumber ?? "",
      "Current Month Dues": "${localizations.currency} ${widget.billDetails.currentMonthDues ?? ""}",
      "Current Month Discount": "${localizations.currency} ${widget.billDetails.currentMonthDiscount ?? ""}",
      "Current Month Fine": "${localizations.currency} ${widget.billDetails.currentMonthFine ?? ""}",
      "Previous Dues": "${localizations.currency} ${widget.billDetails.previousDues ?? ""}",
      "Total Dues": "${localizations.currency} ${widget.billDetails.totalDues ?? ""}",
      "Service Charge": "${localizations.currency} ${widget.billDetails.serviceCharge ?? ""}"
    };
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Column(
        children: [
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
            selectedAccount = accountDetails;
            selectedAccountError = false;
          }),
          const SizedBox(height: halfMargin),
          Padding(
            padding: EdgeInsets.all(halfPadding),
            child: ListView.builder(
                shrinkWrap: true,
                itemCount: data.length,
                itemBuilder: (BuildContext context, int index) {
                  String key = data.keys.elementAt(index);
                  return dataItem(key, "${data[key]}");
                }),
          ),
          const SizedBox(height: halfMargin),
          Column(
            children: [
              // AppButton(
              //     text: localizations.cancel,
              //     buttonStyle: ButtonStyleEnum.stroke,
              //     onPressed: () {
              //       Navigator.pop(context);
              //     }),
              // const SizedBox(height: halfMargin),
              proceedBtn(),
            ],
          )
        ],
      ),
    );
  }

  Widget proceedBtn() {
    return AppButton(
      text: localizations.proceed,
      onPressed: () async {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
        );
      },
      // ),
    );
  }

  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      final charge = double.parse(widget.billDetails.serviceCharge ?? "0");
      final totalDues = double.parse(widget.billDetails.totalDues ?? "0");
      totalPayableDues = charge + totalDues;
      context.read<KhanepaniPaymentBloc>().add(KhanepaniPaymentViewEventRequest(
          counter: widget.counter,
          accountNumber: selectedAccount.accountNumber ?? "",
          amount: totalPayableDues.toString(),
          customerCode: widget.billDetails.customerCode ?? "",
          mPin: mPin));
    }
  }

  Widget dataItem(String title, String detail) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: regularTextStyle(Palette.textColor, false),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Expanded(
            flex: 3,
            child: Text(
              detail,
              style: regularTextStyle(Palette.black, true),
            ),
          )
        ],
      ),
    );
  }
}
