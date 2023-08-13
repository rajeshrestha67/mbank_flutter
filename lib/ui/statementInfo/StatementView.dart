import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

class StatementInfoView extends StatefulWidget {
  const StatementInfoView({Key? key}) : super(key: key);

  @override
  State<StatementInfoView> createState() => _StatementInfoViewState();
}

class _StatementInfoViewState extends State<StatementInfoView> {
  @override
  Widget build(BuildContext context) {
    return StatementInfoViewPage();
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
            AppToolbarView(titleName: "Statement",),
            dataView(),
          ],
        ),
      ),
    );
  }
  
  Widget dataView(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          color: Palette.red,
          height: 100,
          width: 100,
          margin: const EdgeInsets.all(halfMargin),
          child: Center(
            child: Column(
              children: [
                Center(child: Image.asset('assets/icons/ic_mini_statement.png',height: 30,width: 30,color: Palette.primaryColor,)),
                const SizedBox(
                  height: 5,
                ),
                const Center(child: Text(Strings.miniStatement,textAlign: TextAlign.center,))
              ],
            ),
          ),
        ),
        Container(
          color: Palette.green,
          height: 100,
          width: 100,
          margin: const EdgeInsets.all(halfMargin),
          child: Center(
            child: Column(
              children: [
             Image.asset('assets/icons/ic_full_statement.png',height: 30,width: 30,color: Palette.primaryColor,),
                const SizedBox(
                  height: 5,
                ),
          Text(Strings.fullStatement,textAlign: TextAlign.center,)
              ],
            ),
          ),
        )
      ],
      
    );
  }
}

