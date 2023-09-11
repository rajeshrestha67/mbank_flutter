import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class MiniStatementView extends StatefulWidget {
  const MiniStatementView({Key? key}) : super(key: key);


  @override
  State<MiniStatementView> createState() => _MiniStatementViewState();
}

class _MiniStatementViewState extends State<MiniStatementView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(
              titleName: Strings.miniStatement,
            ),
            SizedBox(
              height: 20,
            ),
            miniStatement(),

          ],
        ),
      ),

    );
  }

  Widget miniStatement() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(halfMargin))
            ),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Select Account",),



              ],
            ),
          ),
        )

      ],
    );
  }
}
