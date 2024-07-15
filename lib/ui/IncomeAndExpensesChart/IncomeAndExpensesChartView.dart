import 'package:flutter/material.dart';

import '../../configs/Dimens.dart';
import '../custom/appToolbar/AppToolbar.dart';

class IncomeAndExpensesChartView extends StatelessWidget {
  const IncomeAndExpensesChartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(
              titleName: 'Transaction Analytics',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: padding,
                  top: padding,
                  right: padding,
                  bottom: 65,
                ),
                child: Column(
                  children: [
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
