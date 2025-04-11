import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';


class BalanceInquiryView extends StatefulWidget {
  const BalanceInquiryView({Key? key}) : super(key: key);

  @override
  State<BalanceInquiryView> createState() => _BalanceInquiryViewState();
}

class _BalanceInquiryViewState extends State<BalanceInquiryView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.white,
      child: const Center(
        child: Text(
          'Balance Details Page',style: TextStyle(
            color: Palette.textColor,fontWeight:FontWeight.bold,fontSize: 15
        ),
        ),
      ),
    );
  }
}


