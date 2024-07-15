import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import '../../../../support/RouteTransition/route_transition.dart';
import '../../../IncomeAndExpensesChart/IncomeAndExpensesChartView.dart';
import '../../../decoration/TextStyleManager.dart';

class IncomeAndExpensesView extends StatelessWidget {
  const IncomeAndExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return GestureDetector(
      onTap: (){
        Navigator.push(context, customPageRouteBuilder(const IncomeAndExpensesChartView()));
      },
      child: Container(
        height: MediaQuery.of(context).size.height * .18,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          color: Palette.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Income And Expenses",
                style: mediumHeadingStyle(textColor!),
              ),
              Text(
                "The data provided represent the current month",
                style: regularTextStyle(textColor, false),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TransactionAnalyticsContainer(
                    title: 'Income',
                    icon: Icons.arrow_downward_rounded,
                    amount: 190.0,
                  ),
                  TransactionAnalyticsContainer(
                    title: 'Expenses',
                    icon: Icons.arrow_upward_rounded,
                    amount: 990.0,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class TransactionAnalyticsContainer extends StatelessWidget {
  final String title;
  final IconData icon;
  final double amount;

  const TransactionAnalyticsContainer({
    super.key,
    required this.title,
    required this.icon,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: MediaQuery.of(context).size.width * .44,
      decoration: BoxDecoration(
        color: Palette.white,
        boxShadow: [
          BoxShadow(
            spreadRadius: 3,
            blurRadius: 3,
            color: Theme.of(context).shadowColor,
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
                Text(title, style: TextStyle(color: Palette.primaryColor),),
              ],
            ),
            Text(
              "${AppLocalizations.of(context)!.npr} $amount",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
