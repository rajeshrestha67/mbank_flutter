import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

class AccountInfoView extends StatefulWidget {
  const AccountInfoView({Key? key}) : super(key: key);

  @override
  State<AccountInfoView> createState() => _AccountInfoViewState();
}

class _AccountInfoViewState extends State<AccountInfoView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Palette.primaryColor.withOpacity(0.1),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              accountDetailView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget accountDetailView() {
    return Container(
      margin: const EdgeInsets.only(left:Dimens.margin,right: Dimens.margin),
      child: Row(
        children: const [
          Icon(
            Icons.arrow_back_ios_new,
            color: Palette.primaryColor,
            size: 20,
          ),
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: Text(
                Strings.accountInfo,
                style: TextStyle(
                    color: Palette.textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
