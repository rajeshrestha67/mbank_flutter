import 'package:flutter/cupertino.dart';

import '../widget/BankBannerView.dart';

class RecentView extends StatefulWidget {
  const RecentView({Key? key}) : super(key: key);

  @override
  State<RecentView> createState() => _RecentViewState();
}

class _RecentViewState extends State<RecentView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        BankBannerView(),
        Text('Recent View'),
      ],
    );
  }
}
