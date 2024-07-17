//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
// import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
// import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountBloc.dart';
// import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
// import 'package:mbank_app_flutter/ui/widgets/accounts/repository/AccountRepository.dart';
//
// import '../../../configs/Dimens.dart';
// import '../../../configs/Palette.dart';
// import '../../../configs/Strings.dart';
// import '../../../network/apiResponse/AccountResponse.dart';
//
// class AccountView extends StatelessWidget {
//   const AccountView({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: MultiRepositoryProvider(
//       providers: [
//         RepositoryProvider<AccountRepository>(
//             create: (context) => AccountRepository())
//       ],
//       child: MultiBlocProvider(
//         providers: [
//           BlocProvider<AccountBloc>(
//               create: (context) => AccountBloc(
//                   accountRepository: context.read<AccountRepository>())
//                 //..add(FetchAccount()))
//                 ..add(FetchCustomerDetails()))
//         ],
//         child: const AccountSelectorView(),
//       ),
//     ));
//   }
// }
//
// class AccountSelectorView extends StatefulWidget {
//   const AccountSelectorView({Key? key}) : super(key: key);
//
//   @override
//   State<StatefulWidget> createState() => _AccountSelectorView();
// }
//
// bool _isObscure = false;
// IconData iconData = _isObscure ? Icons.visibility_off : Icons.visibility;
// String selectAccountValue = '';
//
// class _AccountSelectorView extends State<AccountSelectorView> {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AccountBloc, ApiResponseState>(
//         builder: (context, state) {
//       if (state.status == Status.loading) {
//         return const CircularProgressIndicator();
//       } else if (state.status == Status.completed) {
//         return accountSpinnerView(state.data);
//       } else if (state.status == Status.error) {
//         return const Text("There is an error");
//       } else {
//         return Container();
//       }
//     });
//   }
//
//   Widget accountSpinnerView(List<AccountDetails> accountDetailsList) {
//     List<String> accountNumberList = [];
//
//     for (var element in accountDetailsList) {
//       accountNumberList.add('${element.mainCode}');
//     }
//     if (selectAccountValue.isEmpty) {
//       selectAccountValue = accountNumberList[0];
//     }
//     return Padding(
//       padding: const EdgeInsets.all(5.0),
//       child: Container(
//         height: 90,
//         margin: const EdgeInsets.all(10.0),
//         decoration: BoxDecoration(
//             borderRadius: const BorderRadius.all(Radius.circular(15)),
//             border: Border.all(width: 0.2, color: Palette.black)),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             accountFirstColumn(),
//             const SizedBox(
//               height: 5,
//             ),
//             Expanded(
//               child: Padding(
//                   padding: const EdgeInsets.only(
//                       left: 10.0, right: 10.0, bottom: 10.0),
//                   child: DropdownButtonHideUnderline(
//                     child: DropdownButton(
//                       items: accountNumberList.map((String item) {
//                         return DropdownMenuItem(
//                             value: item,
//                             child: Text(
//                               item,
//                               style: const TextStyle(
//                                   color: Palette.black,
//                                   fontSize: mediumTextSize,
//                                   fontFamily: Strings.fontFamily,
//
//                                   fontWeight: FontWeight.normal),
//                             ));
//                       }).toList(),
//                       onChanged: (
//                         String? newValue,
//                       ) {
//                         Toastutils.showToast("clicked: $newValue");
//                         setState(() {
//                           selectAccountValue = newValue!;
//                         });
//                       },
//                       value: selectAccountValue,
//                       icon: const Icon(Icons.keyboard_arrow_down),
//                       isExpanded: true,
//                     ),
//                   )),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget accountFirstColumn() {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0),
//         child: Row(
//           children: [
//             Expanded(
//               child: Row(
//                 children: [
//                   Text(
//                     getText(),
//                     style: const TextStyle(
//                         color: Palette.black,
//                         fontSize: mediumTextSize,
//                         fontFamily: Strings.fontFamily,
//
//                         fontWeight: FontWeight.normal),
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   GestureDetector(
//                     onTap: toggleObscure,
//                     child: Icon(
//                       iconData,
//                       size: 20,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(
//               child: Container(
//                 height: 30,
//                 color: Palette.primaryColor,
//                 child: const Center(
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: 15.0, right: 15.0, top: 5.0, bottom: 5.0),
//                     child: Text(
//                       Strings.primary,
//                       style: TextStyle(
//                           color: Palette.white,
//                           fontSize: regularTextSize,
//                           fontFamily: Strings.fontFamily,
//                           fontWeight: FontWeight.normal),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   String getText() {
//     if (_isObscure) {
//       return Strings.balanceInvisible;
//     }
//     return "some balance";
//   }
//
//   String getAccountText(String item) {
//     if (_isObscure) {
//       return Strings.accountNumberInvisible;
//     }
//     return item;
//   }
//
//   void toggleObscure() {
//     setState(() {
//       _isObscure = !_isObscure;
//     });
//   }
//
//   AccountDetails getPrimeryAccount(List<AccountDetails> accountDetailsList) {
//     for (var element in accountDetailsList) {
//       if (element.primary!) {
//         return element;
//       }
//     }
//     return accountDetailsList[0];
//   }
// }
