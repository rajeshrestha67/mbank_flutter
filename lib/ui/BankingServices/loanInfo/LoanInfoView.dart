import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

class LoanInfoView extends StatefulWidget {
  const LoanInfoView({Key? key}) : super(key: key);

  @override
  State<LoanInfoView> createState() => _LoanInfoViewState();
}

class _LoanInfoViewState extends State<LoanInfoView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.white,
      child: const Center(
        child: Text(
          'Loan Details Page',style: TextStyle(
            fontFamily: Strings.fontFamily,

            color: Palette.textColor,fontWeight:FontWeight.bold,fontSize: 25
        ),
        ),
      ),
    );
  }
}
