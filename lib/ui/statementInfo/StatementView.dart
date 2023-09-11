import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/statementInfo/miniStatement/MiniStatementView.dart';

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>MiniStatementView()));
          },
          child: Container(
            decoration: BoxDecoration(
              color: Palette.liteGrey,
              borderRadius: BorderRadius.all(Radius.circular(halfMargin))
            ),
            margin: const EdgeInsets.all(halfMargin),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                  radius: 35,
                  backgroundColor: Palette.white,
                      child: Center(
                          child: Image.asset(
                        'assets/icons/ic_mini_statement.png',
                        height: 30,
                        width: 30,
                        color: Palette.primaryColor,
                      )),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    const Center(
                        child: Text(
                      Strings.miniStatement,
                      style: TextStyle(fontFamily: Strings.fontFamily,fontSize: regularTextSize),
                      textAlign: TextAlign.center,
                    ))
                  ],
                ),
              ),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Palette.liteGrey,
            borderRadius: BorderRadius.all(Radius.circular(halfMargin))
          ),
          margin: const EdgeInsets.all(halfMargin),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                radius: 35,
                backgroundColor: Palette.white,
                    child: Center(
                        child: Image.asset(
                          'assets/icons/ic_full_statement.png',
                      height: 30,
                      width: 30,
                      color: Palette.primaryColor,
                    )),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Center(
                      child: Text(
                    Strings.fullStatement,
                    style: TextStyle(fontFamily: Strings.fontFamily,fontSize: regularTextSize),
                    textAlign: TextAlign.center,
                  ))
                ],
              ),
            ),
          ),
        ),

      ],
    );
  }
}
