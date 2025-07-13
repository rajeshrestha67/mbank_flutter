import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/transactionAnalytics/TransactionAnalyticsView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/transactionAnalytics/bloc/TransactionAnalyticsBloc.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import '../../../../network/apiResponse/TransactionAnalyticsResponseDetails.dart';
import '../../../../network/repository/TransactionAnalyticsRepository.dart';
import '../../../../support/RouteTransition/route_transition.dart';

class IncomeAndExpensesView extends StatelessWidget {
  const IncomeAndExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TransactionAnalyticsRepository>(
          create: (context) => TransactionAnalyticsRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TransactionAnalyticsBloc>(
            create: (context) => TransactionAnalyticsBloc(
              transactionAnalyticsRepository: context.read<TransactionAnalyticsRepository>(),
            )..add(FetchTransactionAnalyticsDetails()),
          ),
        ],
        child: const IncomeAndExpensesViewPage(),
      ),
    );
  }
}

class IncomeAndExpensesViewPage extends StatefulWidget {
  const IncomeAndExpensesViewPage({super.key});

  @override
  State<IncomeAndExpensesViewPage> createState() => _IncomeAndExpensesViewPageState();
}

class _IncomeAndExpensesViewPageState extends State<IncomeAndExpensesViewPage> {
  @override
  Widget build(BuildContext context) {
    return _buildIncomeAndExpenses();
  }

  Widget _buildIncomeAndExpenses() {
    return GestureDetector(
      onTap: () {
        navigateToPage(context, const TransactionAnalyticsView());
      },
      child: Container(
        // height: MediaQuery.of(context).size.height * .18,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: context.onPrimaryColor,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: padding, vertical: halfPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Income And Expenses",
                style: mediumHeadingStyle(context.regularTextColor),
              ),
              Text(
                "The data provided represent the current month",
                style: regularTextStyle(context.regularTextColor, false),
              ),
              const SizedBox(height: 20),
              BlocBuilder<TransactionAnalyticsBloc, GlobalApiResponseState>(
                builder: (context, state) {
                  if (state.status == GlobalApiStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == GlobalApiStatus.completed) {
                    return incomeAndExpenses(state.data);
                  } else if (state.status == GlobalApiStatus.error) {
                    return const Center(child: Text("Oops Something went wrong"));
                  }
                  return Container(); // Fallback if no condition matches
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget incomeAndExpenses(TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TransactionAnalyticsContainer(
          title: 'Income',
          icon: Icons.arrow_downward_rounded,
          amount: (transactionAnalyticsResponseDetails.incomingTotal ?? 0).toDouble(),
          color: Palette.primaryColor,
        ),
        TransactionAnalyticsContainer(
          title: 'Expenses',
          icon: Icons.arrow_upward_rounded,
          amount: (transactionAnalyticsResponseDetails.outgoingTotal ?? 0).toDouble(),
          color: Palette.red,
        ),
      ],
    );
  }
}

class TransactionAnalyticsContainer extends StatelessWidget {
  final String title;
  final IconData icon;
  final double amount;
  final Color color;

  const TransactionAnalyticsContainer({
    super.key,
    required this.title,
    required this.icon,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: MediaQuery.of(context).size.width * .44,
      decoration: BoxDecoration(
        color: context.onPrimaryColor,
        boxShadow: [
          BoxShadow(
            color: context.shadowColor,
            spreadRadius: 0,
            blurRadius: 10,
          ),
        ],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon),
                Text(
                  title,
                  style: TextStyle(color: color),
                ),
              ],
            ),
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              "${AppLocalizations.of(context)!.npr} $amount",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
