import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/repository/MiniStatementRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';
import 'package:mbank_app_flutter/ui/miniStatement/bloc/miniStatement_bloc.dart';
import 'package:mbank_app_flutter/ui/statementInfo/miniStatement/widget/selectAccountWidget.dart';

import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../support/RouteTransition/route_transition.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../miniStatement/MiniStatementView.dart';

const String tag = "Mini Statement VIew";

class MiniStatement extends StatelessWidget {
  const MiniStatement({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MiniStatementRepository>(
            create: (context) => MiniStatementRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<MiniStatementBloc>(
            create: (context) => MiniStatementBloc(
              miniStatementRepository: context.read<MiniStatementRepository>(),
            ),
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
  State<MiniStatementSelectAccountView> createState() =>
      _MiniStatementSelectAccountViewState();
}

class _MiniStatementSelectAccountViewState
    extends State<MiniStatementSelectAccountView> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(
              titleName: Strings.miniStatement,
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: padding, horizontal: halfPadding),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    boxShadow: [
                      BoxShadow(
                          spreadRadius: 0,
                          blurRadius: 5,
                          color: Theme.of(context).shadowColor)
                    ]),
                child: miniStatement(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget miniStatement() {
    return Padding(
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
          const SizedBox(height: 12),
          proceedButton(),
        ],
      ),
    );
  }

  Widget proceedButton() {
    return GestureDetector(
      onTap: () {
        context.read<MiniStatementBloc>().add(
              FetchMiniStatement(
                selectedAccountNumber: selectedAccount.accountNumber.toString(),
              ),
            );
        Navigator.of(context).push(
          customPageRouteBuilder(
            MiniStatementView(
                selectedAccountNumber:
                    selectedAccount.accountNumber.toString()),
          ),
        );
        AppLog.i("Mini Statement", "${selectedAccount.accountNumber}");
      },
      child: const CustomProceedButton(
        titleName: "proceed",
      ),
    );
  }
}
