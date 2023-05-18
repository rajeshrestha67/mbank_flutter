
import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/ui/dashboard/widget/BankBannerView.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        BankBannerView(),
        Text('Home View'),
      ],
    );
  }
}
