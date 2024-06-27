import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AuthRepository.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/authentication/BiometricAuthenticator.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/RouteContants.dart';
import '../../../support/utils/AssetsManager.dart';
import '../../../support/utils/SharedPreferenceManager.dart';
import '../../../support/utils/ToastUtils.dart';
import '../../../support/utils/Validation.dart';
import '../../../theme/themeBloc/theme_bloc.dart';
import '../../banner/BannerView.dart';
import '../../widgets/reusableWidget/custom_text_field.dart';
import 'bloc/authBloc/login_bloc.dart';

class LoginScreenRedesign extends StatefulWidget {
  const LoginScreenRedesign({Key? key}) : super(key: key);

  @override
  State<LoginScreenRedesign> createState() => _LoginScreenRedesignState();
}

class _LoginScreenRedesignState extends State<LoginScreenRedesign> {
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
            child: const LoginViewRedesign(),
          ),
        ));
  }
}

class LoginViewRedesign extends StatefulWidget {
  const LoginViewRedesign({Key? key}) : super(key: key);

  @override
  State<LoginViewRedesign> createState() => _LoginViewRedesignState();
}

class _LoginViewRedesignState extends State<LoginViewRedesign> {
  final mobileNumberController = TextEditingController(text: "9861446290");
  final passwordController = TextEditingController(text: "2287");

  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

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
    return SafeArea(
      child: Stack(
        children: [
          Container(
            height: height,
            width: width,
            decoration: linearGradient(context),
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: IconButton(
                    icon: Icon(
                      context.read<ThemeBloc>().state == ThemeMode.dark
                          ? Icons.nights_stay
                          : Icons.wb_sunny,
                    ),
                    color: Colors.white,
                    onPressed: () {
                      bool isDarkMode = context.read<ThemeBloc>().state == ThemeMode.dark;
                      context.read<ThemeBloc>().add(
                        ThemeChanged(!isDarkMode),
                      );
                    },

                  ),
                ),
                bankLogoView(),
                loginInputView(context),
                BannerView(
                  type: BannerType.WithType,
                  bannerService: BannerService.LoginScreenImage,
                ),


              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget bankLogoView() {
    return Container(
      decoration: roundEdges(Palette.white),
      margin: const EdgeInsets.symmetric(vertical: halfMargin, horizontal: margin),
      child: Padding(
        padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
        child: Image(
          height: 100,
          width: width,
          image: AssetImage(
              '${AssetsManager.getAssetFilePath()}img_bank_banner.png'),
        ),
      ),
    );
  }

  Widget loginInputView(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return BlocListener<LoginBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context, key: const ObjectKey("Logging in"));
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
              loginForm(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget loginForm(BuildContext context) {
    // final LocaleController localeController = Get.find();
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    return Column(
      children: [
        const SizedBox(height: 10),
        Text(
          AppLocalizations.of(context)!.enterYourCredentialsBelowToLogin,
          style: const TextStyle(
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
                  children: [
                    //login text field
                    Text(
                      AppLocalizations.of(context)!.login,
                      style: loginTextStyle(textColor!),
                    ),

                    //register text field
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RouteConstants.signUpView);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.register,
                      ),
                    ),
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
                        CustomTextField(
                          controller: mobileNumberController,
                          labelText: Strings.mobileNumber,
                          prefixIcon: Icons.person_2_outlined,
                          focusNode: mobileNumberFocusNode,
                        ),
                        const SizedBox(height: 20),
                        CustomTextField(
                          controller: passwordController,
                          labelText: Strings.password,
                          prefixIcon: Icons.key,
                          focusNode: passwordFocusNode,
                        ),
                      ],
                    ),
                  ),
                ),

                Text(
                  AppLocalizations.of(context)!.signInConsent,
                  style: const TextStyle(
                      fontSize: smallTextSize,
                      color: Palette.secondaryTextColor),
                ),

                const SizedBox(height: 20),

                //Login button
                loginButton(),

                biometricView(context),
                //loginWithBiometricsView(),
                const SizedBox(height: 20),

                Column(
                  children: [
                    //forgot password
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.password,
                          style: const TextStyle(
                              fontSize: smallTextSize,
                              color: Palette.secondaryTextColor),
                        ),
                        //login help
                        Text(
                          AppLocalizations.of(context)!.loginHelp,
                          style: const TextStyle(
                              fontSize: smallTextSize,
                              color: Palette.secondaryTextColor),
                        ),

                        // FAQs
                        Text(
                          AppLocalizations.of(context)!.faq,
                          style: const TextStyle(
                            fontSize: smallTextSize,
                            color: Palette.secondaryTextColor,
                            fontFamily: Strings.fontFamily,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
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

  Widget loginButton() {
    return BlocBuilder<LoginBloc, ApiResponseState>(
      builder: (context, state) {
        return TextButton(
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
          child: const Hero(
            tag: 'button',
            child: Text(Strings.login),
          ),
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
