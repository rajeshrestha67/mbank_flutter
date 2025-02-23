import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/l10n/localizatoinBloc/localization_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AuthRepository.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/theme/themeBloc/theme_bloc.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/Feedback/FeedbackView.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/ForgotPassword/ForgotPasswordView.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/LoginHelp/LoginHelp.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/QrMerchant/QrMerchantView.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/calendar/calenderView.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/contact_mbank/contact_mbank.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/coop/ContactCoopScreen.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/coopBranch/CoopBranchView.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/forex/forexView.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/maps/map.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/productAndServices/ProductAndServicesView.dart';
import 'package:mbank_app_flutter/ui/authentication/BiometricAuthenticator.dart';
import 'package:mbank_app_flutter/ui/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/banner/BannerView.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';
import 'package:uuid/uuid.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/RouteContants.dart';
import '../../../support/utils/AssetsManager.dart';
import '../../../support/utils/SharedPreferenceManager.dart';
import '../../../support/utils/ToastUtils.dart';
import '../../../support/utils/Validation.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../LoginQuickServices/offerAndServices/offerAndServicesView.dart';
import '../../widgets/reusableWidget/custom_text_field.dart';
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
        body: SafeArea(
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
                ),
              ],
              child: const LoginPage(),
            ),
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

  /*final mobileNumberController = TextEditingController();
  final passwordController = TextEditingController();*/

  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  String deviceId = "";
  final formKey = GlobalKey<FormState>();

  double width = 0;

  bool loginWithBiometric = false;

  final List<Map<String, dynamic>> quickServiceCategoriesDetails = [
    {
      'icon': 'assets/icons/ic_product_and_services.png',
      'title': 'Product',
      'destination': const ProductAndServicesView(),
    },
    {
      'icon': 'assets/icons/ic_forex.png',
      'title': 'Forex',
      'destination': const ForexView(),
    },
    {
      'icon': 'assets/icons/ic_branch.png',
      'title': 'Branch',
      'destination': const CoopBranchView(),
    },
    {
      'icon': 'assets/icons/ic_map.png',
      'title': 'Map',
      'destination': const MapsView()
    },
    {
      'icon': 'assets/icons/ic_phonebook.png',
      'title': 'Contact Us',
      'destination': const CoopContactScreen(),
    },
    {
      'icon': 'assets/icons/ic_product_and_services.png',
      'title': 'mBank',
      'destination': const ContactMbank(),
    },
    {
      'icon': 'assets/icons/ic_scan_and_pay.png',
      'title': 'QR Merchant list',
      'destination': const Qrmerchantview(),
    },
    {
      'icon': 'assets/icons/ic_calendar.png',
      'title': 'Calender',
      'destination': const CalendarView(),
    },
    {
      'icon': 'assets/icons/ic_discount_calculator.png',
      'title': 'Offer & Services',
      'destination': const OfferAndServicesView(),
    },
    {
      'icon': 'assets/icons/ic_feedback.png',
      'title': 'Feedback',
      'destination': const LoginFeedBackView(),
    },
  ];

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
    return Stack(
      children: [
        Container(
          height: height,
          width: width,
          decoration: linearGradient(context),
        ),
        SingleChildScrollView(
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: Column(
              children: [
                actionButton(),
                loginInputView(context),
                quickServices(),
                BannerView(
                  type: BannerType.WithType,
                  bannerService: BannerService.LoginScreenImage,
                ),
                SizedBox(
                  height: 8,
                ),
                Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      AppConstants.copyRight,
                      textAlign: TextAlign.center,
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget actionButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: padding, vertical: extraSmallPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () {
              final currentLocale = context.read<LocalizationBloc>().state;
              final newLanguage = currentLocale == const Locale('en')
                  ? AppLanguage.nepali
                  : AppLanguage.english;
              context
                  .read<LocalizationBloc>()
                  .add(LocalizationChanged(newLanguage));
              // context.read<LocalizationBloc>().add(LocalizationChanged(AppLanguage.english));

              AppLog.i("Home Screen", "$newLanguage");
            },
            child: Image(
              height: 20,
              image:
                  AssetImage('${AssetsManager.getIconDir()}ic_translate.png'),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          IconButton(
            icon: Icon(
              context.read<ThemeBloc>().state == ThemeMode.dark
                  ? Icons.nights_stay
                  : Icons.wb_sunny_rounded,
            ),
            color: Colors.white,
            onPressed: () {
              final isDarkMode =
                  context.read<ThemeBloc>().state == ThemeMode.dark;
              context.read<ThemeBloc>().add(ThemeChanged(!isDarkMode));
            },
          ),
        ],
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
            Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const Dashboard()));
            break;

          case Status.error:
            LoadingDialog.hide(context);
            // Toastutils.showToast(state.message);
            // ErrorHandler.handleError(state.exception);
            Exception exception = state.exception;
            if (exception is UnauthorisedException) {
              String msg = exception.message;
              // String otp = "";
              msg.replaceAll("unauthorized device. ", "");
              DialogManager.showVerificationWarningDialog(
                  title: "Verify your device",
                  description: msg,
                  onOkPressed: () async {
                    final otp = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            OtpVerificationView(onOtpVerified: (otp) {
                          otp = otp;
                          print(otp);
                        }),
                      ),
                    );
                    if (otp != null) {
                      print("otp:-" + otp);
                      print("device Id:" + deviceId);
                      context.read<LoginBloc>().add(
                            DoLogin(
                                username: mobileNumberController.text,
                                password: passwordController.text,
                                otp: otp,
                                deviceId: deviceId),
                          );
                    } // using for verification Otp
                  });
            }
            break;
          default:
            LoadingDialog.hide(context);
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(
            bottom: padding, left: padding, right: padding),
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

  void proceed(String otp) {
    Toastutils.showToast(otp);
  }

  Widget loginForm(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    return Column(
      children: [
        Container(
          decoration: roundEdges(Palette.white),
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
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const ForgotPassword()));
                          },
                          child: Text(
                            AppLocalizations.of(context)!.password,
                            style: const TextStyle(
                                fontSize: smallTextSize,
                                color: Palette.secondaryTextColor),
                          ),
                        ),
                        //login help
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const LoginHelp(isFaq: false)));
                          },
                          child: Text(
                            AppLocalizations.of(context)!.loginHelp,
                            style: const TextStyle(
                                fontSize: smallTextSize,
                                color: Palette.secondaryTextColor),
                          ),
                        ),

                        // FAQs
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const LoginHelp(isFaq: true)));
                          },
                          child: Text(
                            AppLocalizations.of(context)!.faq,
                            style: const TextStyle(
                              fontSize: smallTextSize,
                              color: Palette.secondaryTextColor,
                              fontFamily: Strings.fontFamily,
                            ),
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
          onPressed: () async {
            final uuid = Uuid();
            String? storedUserNumber =
                await SharedPreferenceManager.getUserNumber();
            String? storedDeviceId =
                await SharedPreferenceManager.getDeviceId();
            String inputNumber = mobileNumberController.text.trim();
            if (inputNumber != storedUserNumber) {
              deviceId = uuid.v4();
            } else {
              if (storedDeviceId == "") {
                deviceId = uuid.v4();
              } else {
                deviceId = storedDeviceId;
              }
            }
            print("device Id:" + deviceId);
            context.read<LoginBloc>().add(DoLogin(
                username: inputNumber,
                password: passwordController.text,
                otp: "",
                deviceId: deviceId));
          },
          child: const Text(Strings.login),
        );
      },
    );
  }

  Widget quickServices() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Container(
        decoration: roundEdges(Theme.of(context).colorScheme.onBackground),
        height: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(padding),
              child: Text(
                AppLocalizations.of(context)!.quickService,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.bodySmall!.color),
              ),
            ),
            quickServicesCategories(),
          ],
        ),
      ),
    );
  }

  Widget quickServicesCategories() {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: quickServiceCategoriesDetails.length,
        itemBuilder: (context, index) {
          final category = quickServiceCategoriesDetails[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => category['destination']),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: padding),
              child: Column(
                children: [
                  SizedBox(
                    height: 50,
                    width: 60,
                    child: Card(
                      elevation: 3,
                      shadowColor: Theme.of(context).shadowColor,
                      color: Theme.of(context).colorScheme.background,
                      child: Center(
                        child: SizedBox(
                          height: 32,
                          child: category['icon'] != null
                              ? Image.asset(
                                  category['icon'],
                                  color: Theme.of(context).iconTheme.color,
                                )
                              : const Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    category['title'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        },
      ),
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
