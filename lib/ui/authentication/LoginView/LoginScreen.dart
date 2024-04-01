import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AuthRepository.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/authentication/BiometricAuthenticator.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/RouteContants.dart';
import '../../../support/utils/AssetsManager.dart';
import '../../../support/utils/SharedPreferenceManager.dart';
import '../../../support/utils/ToastUtils.dart';
import '../../../support/utils/Validation.dart';
import '../../banner/BannerView.dart';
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
        backgroundColor: Palette.primaryColor,
        body: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<AuthRepository>(
                create: (context) => AuthRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<LoginBloc>(
                create: (context) => LoginBloc(
                  authRepository: context.read<AuthRepository>(),
                ),
              ),
            ],
            child: LoginPage(),
          ),
        ));
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final mobileNumberController = TextEditingController(text: "9861446290");
  final passwordController = TextEditingController(text: "2287");

  FocusNode mobileNumberFocusNode = FocusNode();

  final formKey = GlobalKey<FormState>();

  double width = 0;

  bool loginWithBiometric = false;

  retriveLoginWithBiometrics() async {
    loginWithBiometric =
        await SharedPreferenceManager.getFingerPrintLoginEnableClicked();
    setState(() {
      loginWithBiometric;
    });
  }

  Widget biometricView(BuildContext context) {
    return FutureBuilder<String>(
      future: null,
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        retriveLoginWithBiometrics();
        return Center(
          child: loginWithBiometricsView(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Stack(children: [
      Container(
        height: height,
        width: width,
        decoration: linearGradient(),
      ),
      SingleChildScrollView(
        child: Column(
          children: [
            loginInputView(context),
            BannerView(
              type: BannerType.WithType,
              bannerService: BannerService.LoginScreenImage,
            ),
          ],
        ),
      ),
    ]);
  }

  Widget loginInputView(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return BlocListener<LoginBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context, key: ObjectKey("Logging in"));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            Navigator.pushNamed(context, RouteConstants.dashboard);
            break;

          case Status.error:
            LoadingDialog.hide(context);
            Toastutils.showToast(state.message);
            ErrorHandler.handleError(state.exception);
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              loginForm(),
            ],
          ),
        ),
      ),
    );
  }

  Widget loginForm() {
    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          decoration: roundEdges(Palette.white),
          margin: const EdgeInsets.only(top: margin),
          child: Padding(
            padding:
                const EdgeInsets.only(left: halfPadding, right: halfPadding),
            child: Image(
              height: 100,
              width: width,
              image: AssetImage(
                  '${AssetsManager.getAssetFilePath()}img_bank_banner.png'),
            ),
          ),
        ),
        const SizedBox(height: margin),
        const Text(
          Strings.enterYourCredentialsBelowToLogin,
          style: TextStyle(
            fontSize: 12,
            color: Palette.white,
            fontFamily: Strings.fontFamily,
          ),
        ),
        Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(cardRadius))),
          child: Padding(
            padding: const EdgeInsets.all(doublePadding),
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
                          fontSize: largeTextSize,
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
                      fontSize: smallTextSize,
                      color: Palette.secondaryTextColor),
                ),

                const SizedBox(height: 20),

                //Login button
                loginButton(),

                biometricView(context),
                //loginWithBiometricsView(),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    //forgot password
                    Text(
                      Strings.forgotPassword,
                      style: TextStyle(
                          fontSize: smallTextSize,
                          color: Palette.secondaryTextColor),
                    ),
                    Text(
                      Strings.loginHelp,
                      style: TextStyle(
                          fontSize: smallTextSize,
                          color: Palette.secondaryTextColor),
                    ),
                    Text(
                      Strings.faq,
                      style: TextStyle(
                        fontSize: smallTextSize,
                        color: Palette.secondaryTextColor,
                        fontFamily: Strings.fontFamily,
                      ),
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
          color: Palette.hintTextColor,
          fontFamily: Strings.fontFamily,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide:
              const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
          borderRadius: BorderRadius.circular(30),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide:
              const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
          borderRadius: BorderRadius.circular(30.0),
        ),
        contentPadding: const EdgeInsets.all(0.0),
      ),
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
    return BlocBuilder<LoginBloc, ApiResponseState>(
      builder: (context, state) {
        return TextButton(
          child: const Text(Strings.login),
          style: TextButton.styleFrom(
              foregroundColor: Palette.white,
              backgroundColor: Palette.primaryColor,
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

  Widget loginWithBiometricsView() {
    return Visibility(
      visible: loginWithBiometric,
      maintainSize: false,
      maintainAnimation: true,
      maintainState: true,
      child: Padding(
          padding: const EdgeInsets.all(halfPadding),
          child: GestureDetector(
            onTap: () {
              Toastutils.showToast("show auth dialog");
              BiometricAuthenticator().authenticate();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/icons/ic_fingerprint.png",
                  height: 40,
                  width: 40,
                  color: Palette.primaryColor,
                ),
                const SizedBox(width: padding),
                Text(Strings.loginWithBiometrics)
              ],
            ),
          )),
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
