import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/RevenuePaymentItemViews.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/model/GovernementRevenueResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/revenuePayment_bloc.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/model/GovernmentRevenueResponseDetails.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class RevenuePaymentDetailsView extends StatefulWidget {
  final String voucherCode;
  final String amount;
  final GovernmentRevenueResponseDetails? revenueResponseDetails;
  const RevenuePaymentDetailsView({super.key, required this.voucherCode, required this.amount, required this.revenueResponseDetails});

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
            child: RevenuePaymentDetailsViewPage(
              voucherCode: widget.voucherCode,
              amount: widget.amount, revenueResponseDetails: widget.revenueResponseDetails,
            ),
          ),
        ),
      ),
    );
  }
}

class RevenuePaymentDetailsViewPage extends StatefulWidget {
  final String voucherCode;
  final String amount;
  final GovernmentRevenueResponseDetails? revenueResponseDetails;
  const RevenuePaymentDetailsViewPage({super.key, required this.voucherCode, required this.amount,required this.revenueResponseDetails});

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
          // if (state is RevenueDetailsSuccessState<GovernmentRevenueResponse>) {
          //   final response = state.data;
          //   if (response != null) {
          //   }
          // }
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
        CurvedToolBar(titleName: "Revenue Payment"),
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
                    child: inputFormView(),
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
      'Amount:': details?.amount ?? "",
      'Charge:': details?.serviceCharge ?? "",
      'Total Amount:': details?.totalAmount ?? "",
      'Remarks:': details?.remarks ?? "",
    };
    return Expanded(
      child: Column(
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
      ),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: context.localizations.proceed,
        onPressed: () async {

        }
    );
  }
}
