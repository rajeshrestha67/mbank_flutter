import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/fullStatement/FullStatementView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/miniStatement/MiniStatement.dart';

import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class StatementInfoView extends StatefulWidget {
  const StatementInfoView({Key? key}) : super(key: key);

  @override
  State<StatementInfoView> createState() => _StatementInfoViewState();
}

class _StatementInfoViewState extends State<StatementInfoView> {
  @override
  Widget build(BuildContext context) {
    return const StatementInfoViewPage();
  }
}

class StatementInfoViewPage extends StatefulWidget {
  const StatementInfoViewPage({Key? key}) : super(key: key);

  @override
  State<StatementInfoViewPage> createState() => _StatementInfoViewPageState();
}

class _StatementInfoViewPageState extends State<StatementInfoViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(
              titleName: "Statement",
            ),
            dataView(),
          ],
        ),
      ),
    );
  }

  Widget dataView() {
    final List<Map<String, dynamic>> items = [
      {
        'title': AppLocalizations.of(context)!.miniStatement,
        "icons": Image.asset(
          'assets/icons/ic_mini_statement.png',
          height: 30,
          width: 30,
          color: context.primaryColor,
        ),
        'destination': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MiniStatement(),
            ),
          );
        }
      },
      {
        'title': AppLocalizations.of(context)!.fullStatement,
        "icons": Image.asset(
          'assets/icons/ic_full_statement.png',
          height: 30,
          width: 30,
          color: context.primaryColor,
        ),
        'destination': (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FullStatementView(),
            ),
          );
        }
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        for (var item in items)
          GestureDetector(
            onTap: item['destination'],
            child: Container(
              decoration:  BoxDecoration(
                  color: context.backgroundColor,
                  borderRadius: BorderRadius.all(Radius.circular(halfMargin))),
              margin: const EdgeInsets.all(halfMargin),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 35,
                        // backgroundColor: Palette.white,
                        backgroundColor: Palette.primaryColor.withOpacity(0.1),
                        child: Center(child: item['icons']),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Center(
                          child: Text(
                        item['title'],
                        style: const TextStyle(
                            fontFamily: Strings.fontFamily,
                            fontSize: regularTextSize),
                        textAlign: TextAlign.center,
                      ))
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
