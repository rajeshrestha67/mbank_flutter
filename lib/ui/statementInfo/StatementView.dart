import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class StatementInfoView extends StatefulWidget {
  const StatementInfoView({Key? key}) : super(key: key);

  @override
  State<StatementInfoView> createState() => _StatementInfoViewState();
}

class _StatementInfoViewState extends State<StatementInfoView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.white,
      child: const Center(
        child: Text(
          'Statement Details Page',style: TextStyle(
          color: Palette.textColor,fontWeight:FontWeight.bold,fontSize: 25
        ),
        ),
      ),
    );
  }
}
