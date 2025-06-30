import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanStatement/LoanStatementItemRow.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementResponse.dart';

class LoanAccountStatement extends StatelessWidget {
  final String selectedAccount;
  final String fromDate;
  final String toDate;

  const LoanAccountStatement({
    super.key,
    required this.selectedAccount,
    required this.fromDate,
    required this.toDate,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<LoanRepository>(create: (context) => LoanRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoanBloc>(
            create: (context) => LoanBloc(loanRepository: context.read<LoanRepository>())
              ..add(
                FetchLoanStatementEvent(selectedAccountNumber: selectedAccount, fromDate: fromDate, toDate: toDate),
              ),
          ),
        ],
        child: StatementView(
          selectedAccountNumber: selectedAccount,
          fromDate: fromDate,
          toDate: toDate,
        ),
      ),
    );
  }
}

class StatementView extends StatefulWidget {
  final String selectedAccountNumber;
  final String fromDate;
  final String toDate;

  const StatementView({
    super.key,
    required this.selectedAccountNumber,
    required this.fromDate,
    required this.toDate,
  });

  @override
  State<StatementView> createState() => _StatementViewState();
}

class _StatementViewState extends State<StatementView> {
  LoanStatementResponse? loanStatementResponse;
  late AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return _buildFullStatement();
  }

  Widget _buildFullStatement() {
    return BlocListener<LoanBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status case GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status case GlobalApiStatus.completed) {
          LoadingDialog.hide(context);

          //Mini statement Success
          if (state is FetchLoanStatementSuccessState) {
            setState(() {
              loanStatementResponse = state.data;
            });
          }
        } else if (state.status case GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
        } else {
          LoadingDialog.hide(context);
        }
      },
      child: fullStatement(),
    );
  }

  Widget fullStatement() {
    return Expanded(
      child: Column(
        children: [
          accountDetailsView(),
          fullStatementListView(),
        ],
      ),
    );
  }

  Widget accountDetailsView() {
    return (loanStatementResponse != null)
        ? Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.white,
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text("${localizations.accountNumber}: ", style: regularTextStyle(Palette.textColor, true)),
                        Text(widget.selectedAccountNumber, style: regularTextStyle(Palette.textColorBlack, false)),
                      ],
                    ),
                    Text(
                      "${localizations.balanceOfDate} : ${widget.fromDate} ${localizations.to} ${widget.toDate}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: halfPadding),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Text(localizations.openingBalance, style: regularTextStyle(Palette.textColor, false)),
                    //         Text(
                    //           localizations.npr + loanStatementResponse!.details!.openingBalance.toString(),
                    //           style: regularTextStyle(Palette.primaryColor, true),
                    //         ),
                    //       ],
                    //     ),
                    //     Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Text(localizations.closingBalance, style: regularTextStyle(Palette.textColor, false)),
                    //         Text(localizations.npr + loanStatementResponse!.details!.closingBalance.toString(), style: regularTextStyle(Palette.primaryColor, true)),
                    //       ],
                    //     )
                    //   ],
                    // ),
                  ],
                ),
              ),
            ),
          )
        : Container();
  }

  Widget fullStatementListView() {
    List<LoanStatementDetails> loanStatementList = loanStatementResponse?.details ?? [];
    return (loanStatementList.isNotEmpty)
        ? Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, bottom: halfPadding),
              child: Card(
                color: Palette.white,
                child: ListView.builder(
                  itemCount: loanStatementList.length,
                  itemBuilder: (context, index) {
                    LoanStatementDetails loanStatementObj = loanStatementList[index];
                    return LoanStatementItemRow(accountStatement: loanStatementObj);
                  },
                ),
              ),
            ),
          )
        : Container();
  }
}
