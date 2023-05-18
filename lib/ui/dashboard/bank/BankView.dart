import 'package:flutter/cupertino.dart';

import '../../authentication/LoginView/widgets/BannerView.dart';
import '../widget/BankBannerView.dart';

class BankView extends StatefulWidget {
  const BankView({Key? key}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        BankBannerView(),
        Text('Bank View'),
      ],
    );
  }
}
