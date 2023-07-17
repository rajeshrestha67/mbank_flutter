import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

class ExternalBankTransfer extends StatefulWidget {
  const ExternalBankTransfer({Key? key}) : super(key: key);

  @override
  State<ExternalBankTransfer> createState() => _ExternalBankTransferState();
}

class _ExternalBankTransferState extends State<ExternalBankTransfer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [

            ],
          ),
        ),
      ),
    );
  }
}
