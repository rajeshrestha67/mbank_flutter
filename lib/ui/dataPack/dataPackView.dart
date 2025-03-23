// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mbank_app_flutter/configs/Palette.dart';
// import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPayResponse.dart';
// import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
// import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
// import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
// import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
// import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
// import 'package:mbank_app_flutter/ui/dataPack/widget/dataPackPackageList.dart';
// import 'package:mbank_app_flutter/ui/widgets/CustomFormField.dart';
// import '../../configs/Dimens.dart';
// import '../../network/ErrorHandler.dart';
// import '../../network/apiResponse/CategoryResponse.dart';
// import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
// import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
// import '../../network/apiResponse/dataPack/DataPackPackageResponseDetailsHashResponse.dart';
// import '../../network/apiResponse/dataPack/DataPackPackageResponseDetailsPackages.dart';
// import '../../network/base/ApiResponseState.dart';
// import '../../network/repository/DataPackRepository.dart';
// import '../../support/utils/SharedPreferenceManager.dart';
// import '../../support/utils/ToastUtils.dart';
// import '../../support/utils/dialogs/LoadingDialog.dart';
// import '../../support/utils/extensions/AppLog.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import '../paymentAuthentication/PaymentAuthenticationView.dart';
// import '../transactionSuccessView/TransactionSuccessView.dart';
// import '../widgets/accounts/AccountSpinnerView.dart';
// import 'bloc/dataPackPackageBloc/dataPackBloc.dart';
//
// class DataPackView extends StatefulWidget {
//   final Services services;
//
//   const DataPackView({super.key, required this.services});
//
//   @override
//   State<DataPackView> createState() => _DataPackViewState();
// }
//
// class _DataPackViewState extends State<DataPackView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: MultiRepositoryProvider(
//           providers: [
//             RepositoryProvider<DataPackRepository>(create: (context) => DataPackRepository()),
//           ],
//           child: MultiBlocProvider(
//             providers: [
//               BlocProvider<DataPackBloc>(
//                 create: (context) => DataPackBloc(dataPackRepository: context.read<DataPackRepository>()),
//               ),
//             ],
//             child: DataPackViewPage(
//               services: widget.services,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class DataPackViewPage extends StatefulWidget {
//   final Services services;
//
//   const DataPackViewPage({super.key, required this.services});
//
//   @override
//   State<DataPackViewPage> createState() => _DataPackViewPageState();
// }
//
// class _DataPackViewPageState extends State<DataPackViewPage> {
//   String tag = "Data Pack View";
//
//   late AccountDetail selectedAccount;
//   CustomerDetails? customerDetails;
//   DataPackPackageResponseDetailsPackages? selectedDataPackPackage;
//   DataPackPackageResponseDetailsHashResponse selectedHashResponse = DataPackPackageResponseDetailsHashResponse();
//
//   bool selectedAccountError = false;
//
//   bool isSelectDataPack = false;
//   bool isDataVisible = false;
//
//   String mobileNumber = '';
//
//   bool mobileNumberError = false;
//   bool selectDataPackError = false;
//
//   bool showAmountView = false;
//
//   TextEditingController mobileNumberTextController = TextEditingController();
//
//   final formKey = GlobalKey<FormState>();
//   final mobileNumberKey = GlobalKey<FormFieldState>();
//
//   FocusNode mobileNumberFocusNode = FocusNode();
//   FocusNode selectDataPackFocusNode = FocusNode();
//
//   requestFocus() {
//     setState(() {
//       FocusScope.of(context).requestFocus(mobileNumberFocusNode);
//     });
//   }
//
//   getBorderColor() {
//     if (mobileNumberFocusNode.hasFocus) {
//       return Palette.textFieldEditColor;
//     } else {
//       return Palette.editTextStrokeColor;
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     getCustomerDetails();
//   }
//
//   getCustomerDetails() async {
//     CustomerDetails? customerDetails = await SharedPreferenceManager.getCustomerDetails();
//     setState(() {
//       this.customerDetails = customerDetails;
//       AppLog.i("MobileTopup view 1", jsonEncode(customerDetails));
//     });
//   }
//
//   void resetALl() {
//     setState(() {
//       mobileNumberTextController.clear();
//       selectDataPackTextController.clear();
//       isDataVisible = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<DataPackBloc, ApiResponseState>(
//       listener: (context, state) {
//         switch (state.status) {
//           case Status.loading:
//             LoadingDialog.show(context, key: const ObjectKey("requesting Data Pack.."));
//             break;
//
//           case Status.completed:
//             LoadingDialog.hide(context);
//             if (state.data is DataPackPayResponse) {
//               DataPackPayResponse responseData = state.data;
//               String message = responseData.message ?? "";
//               String transId = responseData.transactionIdentifier ?? "";
//
//               Map<String, String> data = {
//                 "Service :": "${widget.services.service}",
//                 "Transaction Id :": transId,
//               };
//
//               Navigator.push(context, MaterialPageRoute(builder: (context) {
//                 return TransactionSuccessView(
//                   data: data,
//                   transactionId: transId,
//                   message: message,
//                 );
//               }));
//             } else {
//               Toastutils.showToast('Unexpected response data');
//             }
//             break;
//
//           case Status.error:
//             LoadingDialog.hide(context);
//             Toastutils.showToast(state.exception.message);
//             ErrorHandler.handleError(state.exception);
//             break;
//
//           default:
//             LoadingDialog.hide(context);
//             break;
//         }
//       },
//       child: inputFormField(),
//     );
//   }
//
//   Widget inputFormField() {
//     return Stack(children: [
//       CurvedToolBar(titleName: widget.services.service),
//       Padding(
//         padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
//         child: Card(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
//           elevation: 4,
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(padding),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AccountSpinnerView(
//                     onAccountSelected: (AccountDetail accountDetails) {
//                       selectedAccount = accountDetails;
//                     },
//                   ),
//                   const SizedBox(height: margin),
//                   mobileNumberFieldAndContactView(),
//                   const SizedBox(height: margin),
//                   selectDataPackView(),
//                   selectedPackageDetails(),
//                   const SizedBox(height: margin),
//                   proceedBtn1(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       )
//     ]);
//   }
//
//   Widget proceedBtn1() {
//     return AppButton(
//         text: context.localizations.proceed,
//         onPressed: () {
//           //if (validateData()) {}
//
//           if (mobileNumberTextController.text.isNotEmpty && selectDataPackTextController.text.isNotEmpty) {
//             if (mobileNumberTextController.text.length != 10 || !mobileNumberTextController.text.startsWith("98")) {
//               showMobileNumberErrorDialog('Please enter a valid mobile number');
//             } else {
//               showConfirmationDialog();
//             }
//           } else {
//             showErrorMessageDialog();
//           }
//         });
//   }
//
//   Widget mobileNumberFieldAndContactView() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 5),
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             mobileNumberField(),
//             const SizedBox(width: 5),
//             selfMobileNumberIcon(),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget mobileNumberField() {
//     return Expanded(
//       child: AppTextField(
//         label: context.localizations.mobileNumber,
//         keyboardType: TextInputType.number,
//         controller: mobileNumberTextController,
//         maxLines: 1,
//         formFieldKey: mobileNumberKey,
//         onChanged: (value) {
//           setState(() {
//             if (value.isNotEmpty) {
//               showAmountView = true;
//             } else {
//               showAmountView = false;
//             }
//           });
//         },
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return context.localizations.mobileNumberIsRequired;
//           }
//           return null;
//         },
//       ),
//     );
//   }
//
//   Widget selfMobileNumberIcon() {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           mobileNumberTextController.text = customerDetails?.mobileNumber ?? "";
//           showAmountView = true;
//         });
//       },
//       child: Container(
//         height: 48,
//         width: 45,
//         decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, borderRadius: const BorderRadius.all(Radius.circular(8))),
//         child: Center(
//           child: Image.asset(
//             'assets/icons/ic_phone.png',
//             fit: BoxFit.fill,
//             width: 28,
//             height: 28,
//             color: Palette.white,
//           ),
//         ),
//       ),
//     );
//   }
//
//   void onDataPackSelected(DataPackPackageResponseDetailsPackages package, int categoryIndex) {
//     setState(() {
//       selectedDataPackPackage = package;
//       isSelectDataPack = true;
//       isDataVisible = true;
//         });
//   }
//
//   void onHashResponse(DataPackPackageResponseDetailsHashResponse hashResponse) {
//     setState(() {
//       selectedHashResponse = hashResponse;
//         });
//   }
//
//   Widget selectDataPackView() {
//     return Container();
//    /* return GestureDetector(
//       onTap: () {
//         Navigator.of(context).push(
//           MaterialPageRoute(
//             builder: (context) => DataPackPackageList(
//               hashResponseCallBack: onHashResponse,
//               dataPackCallBack: onDataPackSelected,
//               serviceIdentifier: widget.services.uniqueIdentifier!,
//             ),
//           ),
//         );
//       },
//       child: AppSpinner(title: selectedDataPackPackage?.name ?? "Select package"),
//     );*/
//   }
//
//   Widget selectedPackageDetails() {
//     return Padding(
//       padding: const EdgeInsets.only(left: doublePadding, bottom: doublePadding),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Visibility(
//             visible: isDataVisible,
//             child: Text("selectedDataPackPackage.description.toString()"),
//           ),
//           const SizedBox(height: 8),
//           const SizedBox(height: 8),
//           Visibility(
//             visible: isDataVisible,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text('Payment Amount:'),
//                 Text(selectedDataPackPackage.amount.toString()),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   bool validateMobileNumber() {
//     String mobileNumber = mobileNumberTextController.text.toString();
//     if (mobileNumber.length == 10) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   bool validateSelectDataPack() {
//     String selectDataPack = selectDataPackTextController.text.toString();
//     if (selectDataPack.isNotEmpty) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   bool validateInputFields() {
//     setState(() {
//       mobileNumberError = !validateMobileNumber();
//       selectDataPackError = !validateSelectDataPack();
//     });
//
//     if (!mobileNumberError && !selectDataPackError /* &&
//         selectedAccount != null &&
//         !selectedAccountError*/
//         ) {
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   void showErrorMessageDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           content: const Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Icon(
//                 Icons.warning,
//                 size: 40,
//               ),
//               Text(
//                 'Fill the given details',
//                 style: TextStyle(fontSize: 20),
//               ),
//             ],
//           ),
//           actions: <Widget>[
//             TextButton(
//               child: const Text('OK'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void showMobileNumberErrorDialog(String errorMessage) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           content: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Icon(
//                 Icons.warning,
//                 size: 40,
//               ),
//               const SizedBox(
//                 width: 50,
//               ),
//               Expanded(
//                   child: Text(
//                 errorMessage,
//                 style: const TextStyle(fontSize: 20),
//               )),
//             ],
//           ),
//           actions: <Widget>[
//             TextButton(
//               child: const Text('OK'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void showConfirmationDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           contentPadding: const EdgeInsets.all(20),
//           content: SingleChildScrollView(
//             // Added to ensure content fits
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.symmetric(vertical: padding),
//                   child: Image.asset(
//                     'assets/images/img_mbank_logo.png',
//                     height: 40,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 _buildDialogContent(), // Extracted method for clarity
//               ],
//             ),
//           ),
//           actions: <Widget>[
//             TextButton(
//               child: const Text("Cancel", style: TextStyle(color: Colors.red)),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//             proceedBtn(),
//           ],
//         );
//       },
//     );
//   }
//
//   Widget _buildDialogContent() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildDialogRow("Account Number", selectedAccount.accountNumber?.toString() ?? ""),
//         const SizedBox(height: 10),
//         _buildDialogRow("Mobile Number", mobileNumberTextController.text),
//         const SizedBox(height: 10),
//         _buildDialogRow("Data Package", selectedDataPackPackage.description.toString()),
//         const SizedBox(height: 10),
//         _buildDialogRow("Remarks", "${widget.services.service}"),
//       ],
//     );
//   }
//
//   Widget _buildDialogRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
//         Expanded(
//           child: Text(value, textAlign: TextAlign.right),
//         ),
//       ],
//     );
//   }
//
//   Widget proceedBtn() {
//     return TextButton(
//       child: const Text("Proceed", style: TextStyle(color: Colors.green)),
//       onPressed: () {
//         if (validateInputFields()) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => PaymentAuthenticationView(mPinResult: mPinReceived),
//             ),
//           );
//         }
//       },
//     );
//   }
//
//   void mPinReceived(String mPinData) {
//     AppLog.i(tag, "mPin on callback: $mPinData");
//
//     if (selectedHashResponse.status == "success") {
//       dataPackRequest(mPinData);
//     } else {
//       AppLog.e("Data Pack View", "DataPackPackageResponse is null");
//     }
//   }
//
//   void dataPackRequest(String mPin) {
//     Navigator.pop(context);
//     context.read<DataPackBloc>().add(
//           FetchDataPackPayDetails(
//             serviceIdentifier: widget.services.uniqueIdentifier!,
//             accountNumber: selectedAccount.accountNumber!,
//             mobileNumber: mobileNumber,
//             amount: selectedDataPackPackage.amount,
//             mPin: mPin,
//             resultMessage: selectedHashResponse.resultMessage,
//             code: selectedDataPackPackage.code,
//             category: selectedDataPackPackage.category,
//             status: selectedHashResponse.status,
//           ),
//         );
//   }
// }
