// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mbank_app_flutter/configs/Dimens.dart';
// import 'package:mbank_app_flutter/network/repository/AuthRepository.dart';
// import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
// import 'package:mbank_app_flutter/ui/authentication/LoginView/widgets/BankBannerView.dart';
//
// import '../../../configs/Palette.dart';
// import '../../../configs/Strings.dart';
// import '../../../support/RouteContants.dart';
// import '../../../support/utils/Validation.dart';
// import 'bloc/authBloc/login_bloc.dart';
// import 'model/LoginData.dart';
//
// class LoginPage extends StatelessWidget {
//   final mobileNumberController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   FocusNode mobileNumberFocusNode = FocusNode();
//
//   final formKey = GlobalKey<FormState>();
//
//   double width = 0;
//
//   LoginPage({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       body: Container(
//         height: MediaQuery.of(context).size.height,
//         color: Palette.primaryColor,
//         child: BlocProvider(
//           create: (context) => LoginBloc(
//             authRepository: context.read<AuthRepository>(),
//           ),
//           child: loginViewRoot(context),
//         ),
//       ),
//     );
//   }
//
//   Widget loginViewRoot(BuildContext context) {
//     return BlocListener<LoginBloc, LoginState>(
//   listener: (context, state) {
//
//   },
//   child: Padding(
//       padding: const EdgeInsets.all(Dimens.padding),
//       child: SingleChildScrollView(
//         physics: const BouncingScrollPhysics(),
//         child: Column(
//           children: [
//             loginForm(),
//             const BankBannerView(),
//             TextButton(
//               child: const Text('contact us'),
//               onPressed: () {
//                 Toastutils().showToast("contact us button clicked");
//                 Navigator.pushNamed(context, RouteConstants.contactCoop);
//               },
//             ),
//           ],
//         ),
//       ),
//     ),
// );
//   }
//
//   Widget loginForm() {
//     return Column(
//       children: [
//         Image(
//           height: 120,
//           width: width,
//           image: const AssetImage('assets/images/img_bank_banner.png'),
//         ),
//         const Text(
//           Strings.enterYourCredentialsBelowToLogin,
//           style: TextStyle(fontSize: 12, color: Palette.white),
//         ),
//         Card(
//           shape: const RoundedRectangleBorder(
//               borderRadius: BorderRadius.all(Radius.circular(12))),
//           margin: const EdgeInsets.all(Dimens.margin),
//           child: Padding(
//             padding: const EdgeInsets.all(Dimens.doublePadding),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     //login textfield
//                     Text(
//                       Strings.login,
//                       style: TextStyle(
//                           color: Palette.textColor,
//                           fontSize: Dimens.largeTextSize,
//                           fontFamily: 'Louis',
//                           fontWeight: FontWeight.w700),
//                     ),
//                     //register textfield
//                     Text(Strings.register),
//                   ],
//                 ),
//                 Form(
//                   key: formKey,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 20.0, horizontal: 0.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         mobileNumberField(),
//                         const SizedBox(height: 20),
//                         passwordField(),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const Text(
//                   Strings.signInConsent,
//                   style: TextStyle(
//                       fontSize: Dimens.smallTextSize,
//                       color: Palette.secondaryTextColor),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 //Login button
//                 loginButton(),
//
//                 const SizedBox(height: 20),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: const [
//                     //forgot password
//                     Text(
//                       Strings.forgotPassword,
//                       style: TextStyle(
//                           fontSize: Dimens.smallTextSize,
//                           color: Palette.secondaryTextColor),
//                     ),
//                     Text(
//                       Strings.loginHelp,
//                       style: TextStyle(
//                           fontSize: Dimens.smallTextSize,
//                           color: Palette.secondaryTextColor),
//                     ),
//                     Text(
//                       Strings.faq,
//                       style: TextStyle(
//                           fontSize: Dimens.smallTextSize,
//                           color: Palette.secondaryTextColor),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         )
//       ],
//     );
//   }
//
//   Widget mobileNumberField() {
//     return TextFormField(
//       controller: mobileNumberController,
//       decoration: InputDecoration(
//           labelText: "9861446290",
//           filled: true,
//           fillColor: Palette.editTextBgColor,
//           prefixIcon: const Icon(Icons.person_2_outlined),
//           hintText: Strings.mobileNumber,
//           hintStyle: const TextStyle(
//               color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
//           enabledBorder: OutlineInputBorder(
//             borderSide: const BorderSide(
//                 color: Palette.editTextStrokeColor, width: 0.6),
//             borderRadius: BorderRadius.circular(30),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderSide: const BorderSide(
//                 color: Palette.editTextStrokeColor, width: 0.6),
//             borderRadius: BorderRadius.circular(30.0),
//           ),
//           contentPadding: const EdgeInsets.all(0.0)),
//       keyboardType: TextInputType.number,
//       textInputAction: TextInputAction.next,
//       validator: (value) => null,
//     );
//   }
//
//   Widget passwordField() {
//     return TextFormField(
//       controller: passwordController,
//       decoration: InputDecoration(
//           labelText: "2287",
//           filled: true,
//           fillColor: Palette.editTextBgColor,
//           prefixIcon: const Icon(
//             Icons.key,
//             color: Palette.hintTextColor,
//           ),
//           hintText: Strings.password,
//           hintStyle: const TextStyle(
//               color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: const BorderSide(
//                 color: Palette.editTextStrokeColor, width: 0.6),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderSide: const BorderSide(
//                 color: Palette.editTextStrokeColor, width: 0.6),
//             borderRadius: BorderRadius.circular(30.0),
//           ),
//           contentPadding: const EdgeInsets.all(0.0)),
//       keyboardType: TextInputType.number,
//       textInputAction: TextInputAction.done,
//       //validator: (value) => state.isValidPassword ? null : "Invalid password",
//       validator: (value) => null,
//     );
//   }
//
//   Widget loginButton() {
//     return BlocBuilder<LoginBloc, LoginState>(
//       builder: (context, state) {
//         return state is LoginSuccessState
//             ? const CircularProgressIndicator()
//             : TextButton(
//                 child: const Text(Strings.login),
//                 style: TextButton.styleFrom(
//                     backgroundColor: Palette.primaryColor,
//                     primary: Palette.white,
//                     minimumSize: const Size.fromHeight(50),
//                     shape: const RoundedRectangleBorder(
//                         borderRadius: BorderRadius.all(Radius.circular(15)))),
//                 onPressed: () {
//                   context.read<LoginBloc>().add(DoLogin(
//                       username: mobileNumberController.text,
//                       password: passwordController.text));
//                 },
//               );
//       },
//     );
//   }
//
//   Validation validateMobileNumber(String? value) {
//     if (value == null) {
//       return Validation(false, 'Mobile number cannot be empty');
//     } else if (value.isEmpty) {
//       return Validation(false, 'Mobile number cannot be empty');
//     } else {
//       return Validation(true, 'success');
//     }
//   }
//
//   Validation validatePassword(String? value) {
//     if (value == null) {
//       return Validation(false, 'Password cannot be empty');
//     } else if (value.isEmpty) {
//       return Validation(false, 'Password cannot be empty');
//     } else {
//       return Validation(true, 'success');
//     }
//   }
// }
