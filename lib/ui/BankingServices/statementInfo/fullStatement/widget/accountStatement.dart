import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/FullStatementResponse.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/apiResponse/FullStatementResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/FullStatementRepository.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/fullStatement/FullStatementItemRow.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/fullStatement/bloc/fullStatement_state.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';
import '../bloc/fullStatement_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AccountStatement extends StatelessWidget {
  final String selectedAccount;
  final String fromDate;
  final String toDate;

  const AccountStatement({
    super.key,
    required this.selectedAccount,
    required this.fromDate,
    required this.toDate,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<FullStatementRepository>(create: (context) => FullStatementRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<FullStatementBloc>(
            create: (context) => FullStatementBloc(fullStatementRepository: context.read<FullStatementRepository>())
              ..add(
                FetchFullStatement(
                  selectedAccountNumber: selectedAccount,
                  fromDate: fromDate,
                  toDate: toDate,
                ),
              ),
          ),
        ],
        child: FullAccountStatement(
          selectedAccountNumber: selectedAccount,
          fromDate: fromDate,
          toDate: toDate,
        ),
      ),
    );
  }
}

class FullAccountStatement extends StatefulWidget {
  final String selectedAccountNumber;
  final String fromDate;
  final String toDate;

  const FullAccountStatement({
    super.key,
    required this.selectedAccountNumber,
    required this.fromDate,
    required this.toDate,
  });

  @override
  State<FullAccountStatement> createState() => _FullAccountStatementState();
}

class _FullAccountStatementState extends State<FullAccountStatement> {
  FullStatementResponse? fullStatementResponse;
  late AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return _buildFullStatement();
  }

  Widget _buildFullStatement() {
    return BlocListener<FullStatementBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status case GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status case GlobalApiStatus.completed) {
          LoadingDialog.hide(context);

          //Mini statement Success
          if (state is FullStatementSuccessState) {
            setState(() {
              fullStatementResponse = state.data;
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
    return (fullStatementResponse != null)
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(localizations.openingBalance, style: regularTextStyle(Palette.textColor, false)),
                            Text(
                              localizations.npr + fullStatementResponse!.details!.openingBalance.toString(),
                              style: regularTextStyle(Palette.primaryColor, true),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(localizations.closingBalance, style: regularTextStyle(Palette.textColor, false)),
                            Text(localizations.npr + fullStatementResponse!.details!.closingBalance.toString(),
                                style: regularTextStyle(Palette.primaryColor, true)),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
        : Container();
  }

  Widget fullStatementListView() {
    List<AccountStatementDtos> statementList = fullStatementResponse?.details?.accountStatementDtos ?? [];
    return (statementList.isNotEmpty)
        ? Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, bottom: halfPadding),
              child: Card(
                color: Palette.white,
                child: ListView.builder(
                  itemCount: statementList.length,
                  itemBuilder: (context, index) {
                    AccountStatementDtos statementObj = statementList[index];
                    return FullStatementItemRow(accountStatement: statementObj);
                  },
                ),
              ),
            ),
          )
        : Container();
  }
}
