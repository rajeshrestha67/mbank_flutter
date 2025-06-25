import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanPayment/LoanPaymentView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/LoanDetails.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class LoanInfoView extends StatefulWidget {
  final CustomerDetails? customerDetails;

  const LoanInfoView({Key? key, required this.customerDetails}) : super(key: key);

  @override
  State<LoanInfoView> createState() => _LoanInfoViewState();
}

class _LoanInfoViewState extends State<LoanInfoView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<LoanRepository>(create: (context) => LoanRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<LoanBloc>(
                create: (context) {
                  final loanBloc = LoanBloc(loanRepository: context.read<LoanRepository>());
                  if (widget.customerDetails != null) {
                    final accountDetailList = widget.customerDetails!.accountDetail ?? [];
                    for (var accountDetail in accountDetailList) {
                      if (accountDetail.primary?.toLowerCase() == "true") {
                        loanBloc.add(FetchLoanDetailEvent(accountNumber: accountDetail.accountNumber ?? ""));
                      }
                    }
                  }
                  return loanBloc;
                },
              )
            ],
            child: LoanInfoPage(customerDetails: widget.customerDetails),
          ),
        ),
      ),
    );
  }
}

class LoanInfoPage extends StatefulWidget {
  final CustomerDetails? customerDetails;

  const LoanInfoPage({Key? key, required this.customerDetails}) : super(key: key);

  @override
  State<LoanInfoPage> createState() => _LoanInfoPageState();
}

class _LoanInfoPageState extends State<LoanInfoPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.backgroundColor,
      child: Stack(
        children: [
          CurvedToolBar(titleName: "Loan Information"),
          Padding(
            padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: Padding(
              padding: const EdgeInsets.all(padding),
              child: loanAccountList(),
            ),
          )
        ],
      ),
    );
  }

  Widget loanAccountList() {
    return BlocBuilder<LoanBloc, GlobalApiResponseState>(builder: (context, state) {
      switch (state.status) {
        case GlobalApiStatus.loading:
          return const Center(child: CircularProgressIndicator());
        case GlobalApiStatus.completed:
          if (state is LoanDetailFetchSuccessState) {
            List<LoanDetails> loanDetails = state.data;
            return configureLoanAccountListView(loanDetails);
          }
          return const SizedBox.shrink();
        case GlobalApiStatus.error:
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
          return const NoDataFoundView();
        default:
          return const SizedBox.shrink();
      }
    });
  }

  Widget configureLoanAccountListView(List<LoanDetails> loanDetails) {
    return ListView.builder(
        itemCount: loanDetails.length,
        itemBuilder: (BuildContext context, int index) {
          return loanAccountRowItem(loanDetails[index]);
        });
  }

  Widget loanAccountRowItem(LoanDetails loanDetail) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              //color: context.primaryColor,
              child: Text(
                loanDetail.product ?? "",
                style: mediumTextStyle(context.regularTextColor, true),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    Text(
                      "Account Number:",
                      style: semiMediumTextStyle(context.regularTextColor, true),
                    ),
                    Text(
                      " ${loanDetail.product ?? ""}",
                      style: semiMediumTextStyle(context.ltGreyTextColor, false),
                    ),
                  ],
                ),
                const SizedBox(height: halfPadding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Disbursed Amount",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "NPR. ${loanDetail.disbursedAmount ?? ""}",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    ),
                    const SizedBox(width: margin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Remaining Loan",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "NPR. ${loanDetail.balance ?? ""}",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: padding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Interest Rate",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "${loanDetail.interestRate ?? ""}%",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    ),
                    const SizedBox(width: margin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Due Interest",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "NPR. ${loanDetail.dueInterest ?? "0"}",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: padding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Due Installment",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "NPR. ${loanDetail.dueInstallment ?? "0"}",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    ),
                    const SizedBox(width: margin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Due Fine",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "NPR. ${loanDetail.dueFine ?? "0"}",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: padding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Issue Date",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          loanDetail.issuedOn ?? "",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    ),
                    const SizedBox(width: margin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Rebate",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          "NPR. ${loanDetail.discount ?? "0"}",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: padding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Matured Date",
                          style: regularTextStyle(context.regularTextColor, true),
                        ),
                        Text(
                          loanDetail.maturesOn ?? "",
                          style: regularTextStyle(context.regularTextColor, false),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: padding),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [Padding(
                    padding: const EdgeInsets.all(halfPadding),
                    child: AppButton(minWidth: 150, text: "Pay Due Amount", onPressed: () {
                      navigateToPage(context, LoanPaymentView(loanDetail: loanDetail, customerDetails: widget.customerDetails));
                    }),
                  )],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

}
