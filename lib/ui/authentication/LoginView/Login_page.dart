import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/widgets/BankBannerView.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/widgets/LoginHeaderView.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.padding),
      child: Column(
        children: const [
          LoginHeaderView(),
          BankBannerView(),
        ],
      ),
    );
  }
}
