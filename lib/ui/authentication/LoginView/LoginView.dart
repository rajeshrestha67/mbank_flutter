import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ApiFactory.dart';
import 'package:mbank_app_flutter/network/apiServices/BankBannerApiService.dart';
import 'package:mbank_app_flutter/network/repository/BankBannerRepository.dart';
import 'package:mbank_app_flutter/support/utils/Validation.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/Login_page.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerBloc.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerEvent.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerState.dart';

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
    return loadLoginView();
    //return getView();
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

  Widget loadLoginView() {
    return Scaffold(
        backgroundColor: Palette.accentColor,
        body: RepositoryProvider(
          create: (context) => BankBannerRepository(
              bankBannerApiService: BankBannerApiService()),
          child: MultiBlocProvider(
            providers: [
              BlocProvider<BankBannerBloc>(
                create: (context) => BankBannerBloc(
                  bankBannerRepository: context.read<BankBannerRepository>(),
                )..add(BankBannerFetchEvent()),
              )
            ],
            child: LoginPage(),
          ),
        ));
  }

  Widget getView() {
    return Scaffold(
      body: BlocConsumer<BankBannerBloc, BankBannerState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is BankBannerLoadingState) {
            return const CircularProgressIndicator();
          }
          if (state is BankBannerFetchedState) {
            return const Text('data feteched');
          }
          return const Text("some flag");
        },
      ),
    );
  }
}
