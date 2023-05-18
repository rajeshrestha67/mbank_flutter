import 'package:flutter/cupertino.dart';

import '../widget/BankBannerView.dart';

class ScanAndPayView extends StatefulWidget {
  const ScanAndPayView({Key? key}) : super(key: key);

  @override
  State<ScanAndPayView> createState() => _ScanAndPayViewState();
}

class _ScanAndPayViewState extends State<ScanAndPayView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        BankBannerView(),
        Text('Scan And Pay View'),
      ],
    );
  }
}
