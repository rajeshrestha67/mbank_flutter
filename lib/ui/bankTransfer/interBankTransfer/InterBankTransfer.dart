import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class InterBankTransfer extends StatefulWidget {
  const InterBankTransfer({Key? key}) : super(key: key);

  @override
  State<InterBankTransfer> createState() => _InterBankTransferState();
}

class _InterBankTransferState extends State<InterBankTransfer> {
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
