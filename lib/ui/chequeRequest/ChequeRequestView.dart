import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class ChequeRequestView extends StatefulWidget {
  const ChequeRequestView({Key? key}) : super(key: key);

  @override
  State<ChequeRequestView> createState() => _ChequeRequestViewState();
}

class _ChequeRequestViewState extends State<ChequeRequestView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.white,
      child: const Center(
        child: Text(
          'Cheque Details Page',style: TextStyle(
          color: Palette.textColor,fontWeight:FontWeight.bold,fontSize: 25
        ),
        ),
      ),
    );
  }
}
