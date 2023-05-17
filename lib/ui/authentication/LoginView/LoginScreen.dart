import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiServices/AuthApiService.dart';
import 'package:mbank_app_flutter/network/apiServices/BankBannerApiService.dart';
import 'package:mbank_app_flutter/network/base/ApiResponse.dart';
import 'package:mbank_app_flutter/network/repository/AuthRepository.dart';
import 'package:mbank_app_flutter/network/repository/BankBannerRepository.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/Login_page.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerBloc.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerEvent.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';
import '../../../support/RouteContants.dart';
import '../../../support/utils/ToastUtils.dart';
import '../../../support/utils/Validation.dart';
import '../../../support/utils/dialogs/DialogManager.dart';
import 'bloc/authBloc/login_bloc.dart';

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
                create: (context) => AuthRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<BankBannerBloc>(
                create: (context) => BankBannerBloc(
                  bankBannerRepository: context.read<BankBannerRepository>(),
                )..add(BankBannerFetchEvent()),
              ),
              BlocProvider<LoginBloc>(
                create: (context) => LoginBloc(
                  authRepository: context.read<AuthRepository>(),
                ),
              )
            ],
            child: LoginPage(),
          ),
        ));
  }
}

class LoginPage extends StatelessWidget {
  final mobileNumberController = TextEditingController(text: "9861446290");
  final passwordController = TextEditingController(text: "2287");

  FocusNode mobileNumberFocusNode = FocusNode();

  final formKey = GlobalKey<FormState>();

  double width = 0;

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return BlocListener<LoginBloc, ApiResponse>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            //show loading screen
            const CircularProgressIndicator();
            break;
          case Status.completed:
            print("coop detail: " + jsonEncode(state.data));
            break;

          case Status.error:
            Toastutils.showToast1(state.message);
            break;

          default:
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(Dimens.padding),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              loginForm(),
              // const BankBannerView(),
              TextButton(
                child: const Text('contact us'),
                onPressed: () {
                  Toastutils().showToast("contact us button clicked");
                  Navigator.pushNamed(context, RouteConstants.contactCoop);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget loginForm() {
    return Column(
      children: [
        Image(
          height: 120,
          width: width,
          image: const AssetImage('assets/images/img_bank_banner.png'),
        ),
        const Text(
          Strings.enterYourCredentialsBelowToLogin,
          style: TextStyle(fontSize: 12, color: Palette.white),
        ),
        Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12))),
          margin: const EdgeInsets.all(Dimens.margin),
          child: Padding(
            padding: const EdgeInsets.all(Dimens.doublePadding),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    //login textfield
                    Text(
                      Strings.login,
                      style: TextStyle(
                          color: Palette.textColor,
                          fontSize: Dimens.largeTextSize,
                          fontFamily: 'Louis',
                          fontWeight: FontWeight.w700),
                    ),
                    //register textfield
                    Text(Strings.register),
                  ],
                ),
                Form(
                  key: formKey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20.0, horizontal: 0.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        mobileNumberField(),
                        const SizedBox(height: 20),
                        passwordField(),
                      ],
                    ),
                  ),
                ),

                const Text(
                  Strings.signInConsent,
                  style: TextStyle(
                      fontSize: Dimens.smallTextSize,
                      color: Palette.secondaryTextColor),
                ),

                const SizedBox(height: 20),

                //Login button
                loginButton(),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    //forgot password
                    Text(
                      Strings.forgotPassword,
                      style: TextStyle(
                          fontSize: Dimens.smallTextSize,
                          color: Palette.secondaryTextColor),
                    ),
                    Text(
                      Strings.loginHelp,
                      style: TextStyle(
                          fontSize: Dimens.smallTextSize,
                          color: Palette.secondaryTextColor),
                    ),
                    Text(
                      Strings.faq,
                      style: TextStyle(
                          fontSize: Dimens.smallTextSize,
                          color: Palette.secondaryTextColor),
                    ),
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget mobileNumberField() {
    return TextFormField(
      controller: mobileNumberController,
      decoration: InputDecoration(
          filled: true,
          fillColor: Palette.editTextBgColor,
          prefixIcon: const Icon(Icons.person_2_outlined),
          hintText: Strings.mobileNumber,
          hintStyle: const TextStyle(
              color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
                color: Palette.editTextStrokeColor, width: 0.6),
            borderRadius: BorderRadius.circular(30),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
                color: Palette.editTextStrokeColor, width: 0.6),
            borderRadius: BorderRadius.circular(30.0),
          ),
          contentPadding: const EdgeInsets.all(0.0)),
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      validator: (value) => null,
    );
  }

  Widget passwordField() {
    return TextFormField(
      controller: passwordController,
      decoration: InputDecoration(
          filled: true,
          fillColor: Palette.editTextBgColor,
          prefixIcon: const Icon(
            Icons.key,
            color: Palette.hintTextColor,
          ),
          hintText: Strings.password,
          hintStyle: const TextStyle(
              color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
                color: Palette.editTextStrokeColor, width: 0.6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
                color: Palette.editTextStrokeColor, width: 0.6),
            borderRadius: BorderRadius.circular(30.0),
          ),
          contentPadding: const EdgeInsets.all(0.0)),
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      //validator: (value) => state.isValidPassword ? null : "Invalid password",
      validator: (value) => null,
    );
  }

  Widget loginButton() {
    return BlocBuilder<LoginBloc, ApiResponse>(
      builder: (context, state) {
        return TextButton(
          child: const Text(Strings.login),
          style: TextButton.styleFrom(
              backgroundColor: Palette.primaryColor,
              primary: Palette.white,
              minimumSize: const Size.fromHeight(50),
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)))),
          onPressed: () {
            context.read<LoginBloc>().add(DoLogin(
                username: mobileNumberController.text,
                password: passwordController.text));
          },
        );
      },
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

showToast() {
  Toastutils.showToast1("login success");
}
