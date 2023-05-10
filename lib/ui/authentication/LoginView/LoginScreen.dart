import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiServices/AuthApiService.dart';
import 'package:mbank_app_flutter/network/apiServices/BankBannerApiService.dart';
import 'package:mbank_app_flutter/network/repository/AuthRepository.dart';
import 'package:mbank_app_flutter/network/repository/BankBannerRepository.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/Login_page.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerBloc.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerEvent.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Palette.loginBgColor,
        body: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<BankBannerRepository>(
                create: (context) => BankBannerRepository(
                    bankBannerApiService: BankBannerApiService())),
            RepositoryProvider<AuthRepository>(
                create: (context) =>
                    AuthRepository(authApiService: AuthApiService())),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<BankBannerBloc>(
                create: (context) => BankBannerBloc(
                  bankBannerRepository: context.read<BankBannerRepository>(),
                )..add(BankBannerFetchEvent()),
              ),
            ],
            child: LoginPage(),
          ),
        ));
  }
}
