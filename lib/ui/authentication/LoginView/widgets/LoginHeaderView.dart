import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../../../configs/Strings.dart';

class LoginHeaderView extends StatefulWidget {
  const LoginHeaderView({Key? key}) : super(key: key);

  @override
  State<LoginHeaderView> createState() => _LoginHeaderView();
}

class _LoginHeaderView extends State<LoginHeaderView> {
  final mobileNumberController = TextEditingController();
  final passwordController = TextEditingController();

  FocusNode mobileNumberFocusNode = FocusNode();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
   return Container();
  }


}
