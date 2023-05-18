import 'package:flutter/cupertino.dart';

import '../widget/BankBannerView.dart';

class More extends StatefulWidget {
  const More({Key? key}) : super(key: key);

  @override
  State<More> createState() => _MoreState();
}

class _MoreState extends State<More> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        BankBannerView(),
        Text('More View'),
      ],
    );
  }
}
