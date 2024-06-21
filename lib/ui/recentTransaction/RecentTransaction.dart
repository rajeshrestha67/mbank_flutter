import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../configs/Strings.dart';

class RecentTransaction extends StatelessWidget {
  final RecentTransactionPojo recentTransactionPojo;

  const RecentTransaction({
    Key? key,
    required this.recentTransactionPojo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<String> dataList = [
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",
      "Recent Transactions",

    ];
    return Expanded(
      child: Column(
        children: [
          Text(AppLocalizations.of(context)!.recentTransactions),
          //recentTransactionList(),
          Expanded(
            child: ListView.builder(
                itemCount: dataList.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(dataList[index]),
                  );
                }),
          )
        ],
      ),
    );
  }

/*Widget recentTransactionList() {


  }*/
}
