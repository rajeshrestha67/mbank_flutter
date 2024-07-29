import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/FullStatementResponse.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../configs/Dimens.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../network/repository/FullStatementRepository.dart';
import '../bloc/fullStatement_bloc.dart';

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
        RepositoryProvider<FullStatementRepository>(
          create: (context) => FullStatementRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<FullStatementBloc>(
            create: (context) => FullStatementBloc(
              fullStatementRepository: context.read<FullStatementRepository>(),
            )..add(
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
  @override
  Widget build(BuildContext context) {
    return _buildFullStatement();
  }

  Widget _buildFullStatement() {
    return BlocBuilder<FullStatementBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state.status == Status.completed) {
          return fullStatement(state.data as FullStatementResponse);
        } else if (state.status == Status.error) {
          return Text("Something Went Wrong! ${state.message}");
        }
        return Container();
      },
    );
  }

  Widget fullStatement(FullStatementResponse fullStatementResponse) {
    return Container(
      height: MediaQuery.of(context).size.height * .6,
      child: SingleChildScrollView(
        child: Column(
          children: [
            beneficiaryView(fullStatementResponse),
            accountFullStatement(fullStatementResponse),
          ],
        ),
      ),
    );
  }

  Widget beneficiaryView(FullStatementResponse fullStatementResponse) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * .13,
        padding: const EdgeInsets.all(halfPadding),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onPrimaryContainer,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              spreadRadius: 0,
              blurRadius: 5,
              color: Theme.of(context).shadowColor,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Beneficiary A/C No: ${widget.selectedAccountNumber}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "Balance of Date: ${widget.fromDate} to ${widget.toDate}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Opening Balance",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      AppLocalizations.of(context)!.npr +
                          fullStatementResponse.details!.openingBalance
                              .toString(),
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Palette.primaryColor),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Closing Balance",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      AppLocalizations.of(context)!.npr +
                          fullStatementResponse.details!.closingBalance
                              .toString(),
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Palette.primaryColor),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget accountFullStatement(FullStatementResponse fullStatementResponse) {
    final textColor = Palette.white;
    final oddRowColor = Theme.of(context).colorScheme.surface;
    final evenRowColor = Theme.of(context).colorScheme.onBackground;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dataRowMaxHeight: 60,
        columnSpacing: 5.0,
        headingRowColor: MaterialStateColor.resolveWith(
                (states) => Colors.lightGreen.shade300),
        columns: [
          DataColumn(
            label: Center(
              child: Text(
                'Date',
                style: TextStyle(color: textColor),
              ),
            ),
          ),
          DataColumn(
              label: Center(
                  child: Text('Debit /Rs.', style: TextStyle(color: textColor)))),
          DataColumn(
              label: Center(
                  child: Text('Credit /Rs.', style: TextStyle(color: textColor)))),
          DataColumn(
              label: Center(
                  child: Text('Remarks', style: TextStyle(color: textColor)))),
        ],
        rows: List.generate(
            fullStatementResponse.details!.accountStatementDtos!.length,
                (index) {
              Color rowColor = index % 2 == 0 ? evenRowColor : oddRowColor;

              return DataRow(
                color: MaterialStateColor.resolveWith((states) => rowColor),
                cells: [
                  DataCell(Text(fullStatementResponse
                      .details!.accountStatementDtos![index].transactionDate
                      .toString())),
                  DataCell(Center(
                    child: Text(
                      fullStatementResponse
                          .details!.accountStatementDtos![index].debit !=
                          null
                          ? fullStatementResponse
                          .details!.accountStatementDtos![index].debit
                          .toString()
                          : "0",
                      style: const TextStyle(color: Palette.red),
                    ),
                  )),
                  DataCell(Center(
                    child: Text(
                      fullStatementResponse
                          .details!.accountStatementDtos![index].credit !=
                          null
                          ? fullStatementResponse
                          .details!.accountStatementDtos![index].credit
                          .toString()
                          : "0",
                      style: TextStyle(color: Palette.primaryColor),
                    ),
                  )),
                  DataCell(Text(fullStatementResponse
                      .details!.accountStatementDtos![index].remarks
                      .toString())),
                ],
              );
            }),
      ),
    );
  }
}
