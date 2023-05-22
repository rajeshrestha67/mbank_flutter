import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class FundTransferView extends StatefulWidget {
  const FundTransferView({Key? key}) : super(key: key);

  @override
  State<FundTransferView> createState() => _FundTransferViewState();
}

class _FundTransferViewState extends State<FundTransferView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.white,
      child: const Center(
        child: Text(
          'Fund Transfer Details Page',style: TextStyle(
          color: Palette.textColor,fontWeight:FontWeight.bold,fontSize: 25
        ),
        ),
      ),
    );
  }
}
