import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

class ChequeRequestView extends StatefulWidget {
  const ChequeRequestView({Key? key}) : super(key: key);

  @override
  State<ChequeRequestView> createState() => _ChequeRequestViewState();
}

class _ChequeRequestViewState extends State<ChequeRequestView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Cheque request"),
            Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
              child: Card(
                child: Container(
                  color: Palette.white,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget chequeRequestView() {
    return Container();
  }
}
