import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ApiFactory.dart';
import 'package:mbank_app_flutter/network/ConnectivityService.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/Validation.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/banner/banner_bloc.dart';

import '../../../configs/Strings.dart';
import 'bloc/banner/banner_bloc.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final mobileNumberController = TextEditingController();
  final passwordController = TextEditingController();

  FocusNode mobileNumberFocusNode = FocusNode();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => BannerBloc(
        RepositoryProvider.of<ApiFactory>(context),
        RepositoryProvider.of<ConnectivityService>(context),
      )..add(LoadBannerEvent()),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Palette.primaryColor,
        body: BlocBuilder<BannerBloc, BannerState>(
          builder: (context, state) {
            if (state is BannerLoading) {
              return CircularProgressIndicator();
            }
            if (state is BannerLoaded) {
              return Center(
                child: Text("Login view"),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Validation validateMobileNumber(String? value) {
    if (value == null) {
      return Validation(false, 'Mobile number cannot be empty');
    } else if (value.isEmpty) {
      return Validation(false, 'Mobile number cannot be empty');
    } else {
      return Validation(true, 'success');
    }
  }

  Validation validatePassword(String? value) {
    if (value == null) {
      return Validation(false, 'Password cannot be empty');
    } else if (value.isEmpty) {
      return Validation(false, 'Password cannot be empty');
    } else {
      return Validation(true, 'success');
    }
  }
}
