import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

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
        child: Column(
          children: [
            Row(
              children: [
                // Icon(icon:Icons.arr)
              ],

            ),
          ],
        ),


      ),
      );
  }
}
