import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';
import '../../../network/ErrorHandler.dart';
import '../../../network/base/ApiResponseState.dart';
import '../../../network/repository/AuthRepository.dart';
import '../../../support/utils/AssetsManager.dart';
import '../../../support/utils/dialogs/LoadingDialog.dart';
import 'bloc/authBloc/login_bloc.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LoginDialog extends StatefulWidget {
  const LoginDialog({Key? key}) : super(key: key);

  @override
  State<LoginDialog> createState() => _LoginDialogState();
}

class _LoginDialogState extends State<LoginDialog> {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: MultiRepositoryProvider(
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
          )
        ],
        child: const LoginDialogView(),
      ),
    ));
  }
}

class LoginDialogView extends StatefulWidget {
  const LoginDialogView({Key? key}) : super(key: key);

  @override
  State<LoginDialogView> createState() => _LoginDialogViewState();
}

class _LoginDialogViewState extends State<LoginDialogView> {
  double width = 0;
  final mobileNumberController = TextEditingController(text: "9861446290");
  final passwordController = TextEditingController(text: "2287");

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return BlocListener<LoginBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            //show loading screen
            // const CircularProgressIndicator();
            LoadingDialog.show(context, key: const ObjectKey("Logging in"));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            Toastutils.showToast("Logged in successfully");
            Navigator.of(context).pop();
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
      child: loginForm(),
    );
  }

  Widget loginForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              height: 120,
              width: width,
              color: Palette.primaryColor,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image(
                height: 120,
                width: width,
                image: AssetImage(
                    '${AssetsManager.getAssetFilePath()}img_bank_banner.png'),
              ),
            ),
          ],
        ),
        Text(
          AppLocalizations.of(context)!.enterYourCredentialsBelowToLogin,
          style: const TextStyle(fontSize: 12, color: Palette.textColor),
        ),
        Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            children: [
              Text(
                AppLocalizations.of(context)!.login,
                style: const TextStyle(
                    color: Palette.textColor,
                    fontSize: largeTextSize,
                    fontFamily: 'Louis',
                    fontWeight: FontWeight.w700),
              ),

              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20.0, horizontal: 0.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    mobileNumberField(),
                    const SizedBox(height: 20),
                    passwordField(),
                  ],
                ),
              ),

              Text(
                AppLocalizations.of(context)!.signInConsent,
                style: const TextStyle(
                    fontSize: smallTextSize, color: Palette.secondaryTextColor),
              ),

              const SizedBox(height: 20),

              //Login button
              loginButton(),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  //forgot password
                  Text(
                    AppLocalizations.of(context)!.forgotPassword,
                    style: const TextStyle(
                        fontSize: smallTextSize,
                        color: Palette.secondaryTextColor),
                  ),
                  Text(
                    AppLocalizations.of(context)!.loginHelp,
                    style: const TextStyle(
                        fontSize: smallTextSize,
                        color: Palette.secondaryTextColor),
                  ),
                  Text(
                    AppLocalizations.of(context)!.faq,
                    style: const TextStyle(
                        fontSize: smallTextSize,
                        color: Palette.secondaryTextColor),
                  ),
                ],
              )
            ],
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
        hintText: AppLocalizations.of(context)!.mobileNumber,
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
          hintText: AppLocalizations.of(context)!.password,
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
          style: TextButton.styleFrom(
              foregroundColor: Palette.white,
              backgroundColor: Palette.primaryColor,
              minimumSize: const Size.fromHeight(50),
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)))),
          onPressed: () async{
            context.read<LoginBloc>().add(DoLogin(
                username: mobileNumberController.text,
                password: passwordController.text,
              otp: "",
              deviceId: await SharedPreferenceManager.getDeviceId()
            ));
          },
          child: Text(AppLocalizations.of(context)!.login),
        );
      },
    );
  }
}
