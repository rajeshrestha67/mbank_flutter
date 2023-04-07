import 'package:flutter/cupertino.dart';

class BankView extends StatefulWidget {
  const BankView({Key? key}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('Bank View'),

    );
  }
}
