import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/MiniStatementResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/MiniStatementRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/miniStatement/bloc/miniStatement_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/miniStatement/bloc/miniStatement_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/miniStatement/widget/selectAccountWidget.dart';

const String tag = "Mini Statement VIew";

class MiniStatement extends StatelessWidget {
  const MiniStatement({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider<MiniStatementRepository>(create: (context) => MiniStatementRepository())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<MiniStatementBloc>(
            create: (context) => MiniStatementBloc(miniStatementRepository: context.read<MiniStatementRepository>()),
          ),
        ],
        child: const MiniStatementSelectAccountView(),
      ),
    );
  }
}

class MiniStatementSelectAccountView extends StatefulWidget {
  const MiniStatementSelectAccountView({super.key});

  @override
  State<MiniStatementSelectAccountView> createState() => _MiniStatementSelectAccountViewState();
}

class _MiniStatementSelectAccountViewState extends State<MiniStatementSelectAccountView> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  late AppLocalizations localizations;
  MiniStatementResponse? miniStatementResponse;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: BlocListener<MiniStatementBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status case GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: UniqueKey());
            } else if (state.status case GlobalApiStatus.completed) {
              LoadingDialog.hide(context);

              //Mini statement Success
              if (state is MiniStatementSuccessState) {
                setState(() {
                  miniStatementResponse = state.data;
                });
              }
            } else if (state.status case GlobalApiStatus.error) {
              LoadingDialog.hide(context);
              ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            } else {
              LoadingDialog.hide(context);
            }
          },
          child: Stack(
            children: [
              CurvedToolBar(titleName: Strings.miniStatement),
              Padding(
                padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin, bottom: halfPadding),
                child: miniStatementView(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget miniStatementView() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          children: [
            SelectAccountWidget(
              onAccountSelected: (AccountDetail accountDetails) {
                AppLog.i(tag, "on account selected: ${accountDetails.mainCode}");
                //setState(() {
                selectedAccount = accountDetails;
                selectedAccountError = false;
                //});
              },
            ),
            const SizedBox(height: margin),
            proceedButton(),
            miniStatement(miniStatementResponse)
          ],
        ),
      ),
    );
  }

  Widget proceedButton() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          context.read<MiniStatementBloc>().add(FetchMiniStatement(selectedAccountNumber: selectedAccount.accountNumber.toString()));
        });
  }

  Widget miniStatement(MiniStatementResponse? miniStatementResponse) {
    const textColor = Palette.textColor;
    final oddRowColor = Theme.of(context).colorScheme.surface;
    final evenRowColor = Theme.of(context).colorScheme.onBackground;
    //return Container(height: 200, color: Palette.primaryColor, child: Text("has data"));
    if (miniStatementResponse != null && miniStatementResponse.details != null) {
      return Column(
        children: [
          const SizedBox(height: margin),
          SizedBox(
            width: double.infinity,
            child: DataTable(
              dataRowMaxHeight: 60,
              columnSpacing: 10.0,
              headingRowColor: WidgetStateColor.resolveWith((states) => Colors.grey.shade300),
              columns: const [
                DataColumn(label: Text('Date', style: TextStyle(color: textColor))),
                DataColumn(label: Text('Remarks', style: TextStyle(color: textColor))),
                DataColumn(label: Text('Amount /Rs.', style: TextStyle(color: textColor))),
              ],
              rows: List.generate(miniStatementResponse.details!.ministatementList!.length, (index) {
                Color rowColor = index % 2 == 0 ? evenRowColor : oddRowColor;
                return DataRow(
                  color: WidgetStateColor.resolveWith((states) => rowColor),
                  cells: [
                    DataCell(Text(miniStatementResponse.details!.ministatementList![index].transactionDate.toString())),
                    DataCell(Text(miniStatementResponse.details!.ministatementList![index].remarks.toString())),
                    DataCell(Text(miniStatementResponse.details!.ministatementList![index].amount.toString())),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: margin),
          Text("Available Balance ${miniStatementResponse.details!.availableBalance} as of ${miniStatementResponse.details!.balanceDate}"),
        ],
      );
    } else {
      return Container();
    }
  }
}
