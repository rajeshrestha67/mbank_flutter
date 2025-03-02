// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mbank_app_flutter/configs/Dimens.dart';
// import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
// import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
// import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
// import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
// import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
// import 'package:mbank_app_flutter/ui/SelectBranchView/SelectBranchView.dart';
// import 'package:mbank_app_flutter/ui/beneficiary/bloc/BeneficiaryBloc.dart';
//
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// import '../../configs/Palette.dart';
// import '../../configs/Strings.dart';
// import '../../network/ErrorHandler.dart';
// import '../../support/utils/ToastUtils.dart';
// import '../../support/utils/dialogs/LoadingDialog.dart';
// import '../custom/CustomEditTextField/AppTextField.dart';
// import '../custom/appToolbar/AppToolbar.dart';
// import '../custom/customButton/CustomButton.dart';
// import 'bloc/BeneficiaryEvent.dart';
//
// class AddBeneficiaryView extends StatefulWidget {
//   final Function(List<BeneficiaryResponseDetails>) addedBeneficiaryDetail;
//   final bool edit;
//   final BeneficiaryResponseDetails? editBeneficiaryItem;
//
//   const AddBeneficiaryView({Key? key, required this.addedBeneficiaryDetail, required this.edit, this.editBeneficiaryItem}) : super(key: key);
//
//   @override
//   State<AddBeneficiaryView> createState() => _AddBeneficiaryViewState();
// }
//
// class _AddBeneficiaryViewState extends State<AddBeneficiaryView> {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: MultiRepositoryProvider(
//           providers: [
//             RepositoryProvider<BeneficiaryRepository>(create: (context) => BeneficiaryRepository()),
//           ],
//           child: MultiBlocProvider(
//             providers: [
//               BlocProvider<AddBeneficiaryBloc>(create: (context) => BeneficiaryBloc(beneficiaryRepository: context.read<BeneficiaryRepository>())),
//               BlocProvider<UpdatedBeneficiaryBloc>(
//                   create: (context) => BeneficiaryBloc(beneficiaryRepository: context.read<BeneficiaryRepository>())),
//             ],
//             child: AddUpdateBeneficiaryPage(
//               addedBeneficiaryDetail: widget.addedBeneficiaryDetail,
//               edit: widget.edit,
//               editBeneficiaryItem: widget.editBeneficiaryItem,
//             ),
//           )),
//     );
//   }
// }
//
// class AddUpdateBeneficiaryPage extends StatefulWidget {
//   final Function(List<BeneficiaryResponseDetails>) addedBeneficiaryDetail;
//   final bool edit;
//   final BeneficiaryResponseDetails? editBeneficiaryItem;
//
//   const AddUpdateBeneficiaryPage({Key? key, required this.addedBeneficiaryDetail, required this.edit, this.editBeneficiaryItem}) : super(key: key);
//
//   @override
//   State<AddUpdateBeneficiaryPage> createState() => _AddUpdateBeneficiaryPageState();
// }
//
// class _AddUpdateBeneficiaryPageState extends State<AddUpdateBeneficiaryPage> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController accountNumberController = TextEditingController();
//
//   bool nameHolderError = false;
//   bool accountNumberError = false;
//
//   String nameErrorMsg = "";
//   String accountNumberErrorMsg = "";
//
//   //add Beneficiary View Data
//   late BeneficiaryResponseDetails beneficiaryEditDetails;
//   String accountNumberText = '';
//   String nameText = '';
//   String? branchName = 'Select Branch';
//
//   //object for add api
//
//   //branch
//   late CoopBranchResponseDetails coopBranchResponseDetails;
//   late List<CoopBranchResponseDetails> bankBranchList;
//
//   late BeneficiaryResponseDetails beneficiaryDetail;
//
//   List<BeneficiaryResponseDetails> beneficiaryResponseDetails = [];
//
//   bool nameValidation(String name) {
//     if (name.isEmpty) {
//       nameErrorMsg = "Empty Name Field";
//       return false;
//     } else if (name.split(" ").length == 1) {
//       nameErrorMsg = "Enter Full Name";
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   bool accountNumberValidation(String accountNumber) {
//     if (accountNumber.isEmpty) {
//       accountNumberErrorMsg = "Empty Account Number Field";
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.editBeneficiaryItem != null) {
//       beneficiaryEditDetails = widget.editBeneficiaryItem!;
//       nameController.text = beneficiaryEditDetails.name.toString();
//       accountNumberController.text = beneficiaryEditDetails.accountNumber.toString();
//       branchName = beneficiaryEditDetails.bankBranchName.toString();
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<AddBeneficiaryBloc, ApiResponseState>(
//       listener: (context, state) {
//         switch (state.status) {
//           case Status.loading:
//             LoadingDialog.show(context, key: const ObjectKey("Adding.."));
//             break;
//           case Status.completed:
//             LoadingDialog.hide(context);
//             showDialog(
//                 context: context,
//                 builder: (context) => Padding(
//                       padding: const EdgeInsets.all(15.0),
//                       child: AlertDialog(
//                         insetPadding: EdgeInsets.zero,
//                         shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
//                         title: const Text(
//                           "Beneficiary Added/Updated",
//                           style: TextStyle(fontSize: mediumTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.bold),
//                         ),
//                         content: Builder(builder: (context) {
//                           var width = MediaQuery.of(context).size.width;
//
//                           return SizedBox(
//                               width: width,
//                               child: const Text(
//                                 'Beneficiary Added/Updated Successfully',
//                                 style: TextStyle(fontSize: smallTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.normal),
//                               ));
//                         }),
//                         actions: [
//                           TextButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                                 setState(() {
//                                   addBeneficiary(state.data);
//                                   print('success');
//                                   // BeneficiaryResponse beneficiaryResponse= state.data;
//                                   // List<BeneficiaryResponseDetails> beneficiaryDetails=beneficiaryResponse.details!;
//                                   // beneficiaryDetails
//                                   //     .add(BeneficiaryResponseDetails(
//                                   //   name: nameText,
//                                   //   accountNumber: accountNumberText,
//                                   //   bankBranchName: branchName,
//                                   //   bankName:bankBranchResponseDetails.bank
//                                   //
//                                   // ));
//                                   nameController.clear();
//                                   accountNumberController.clear();
//                                 });
//                               },
//                               child: Text(
//                                 Strings.ok,
//                                 style: const TextStyle(fontSize: smallTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.normal),
//                               ))
//                         ],
//                       ),
//                     ));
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
//         }
//       },
//       child: SafeArea(
//         child: Container(
//           color: Palette.getBackgroundColorWithOpacity(),
//           child: Expanded(
//             child: Column(
//               children: [
//                 AppToolbarView(
//                   titleName: AppLocalizations.of(context)!.addBeneficiary,
//                 ),
//                 Expanded(child: SingleChildScrollView(child: mainView())),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget mainView() {
//     return BlocListener<UpdatedBeneficiaryBloc, ApiResponseState>(
//       listener: (context, state) {
//         switch (state.status) {
//           case Status.loading:
//             LoadingDialog.show(context, key: const ObjectKey("Adding.."));
//             break;
//           case Status.completed:
//             LoadingDialog.hide(context);
//             showDialog(
//                 context: context,
//                 builder: (context) => Padding(
//                       padding: const EdgeInsets.all(15.0),
//                       child: AlertDialog(
//                         insetPadding: EdgeInsets.zero,
//                         shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
//                         title: const Text(
//                           "Beneficiary Added/Updated",
//                           style: TextStyle(fontSize: mediumTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.bold),
//                         ),
//                         content: Builder(builder: (context) {
//                           var width = MediaQuery.of(context).size.width;
//
//                           return SizedBox(
//                               width: width,
//                               child: const Text(
//                                 'Beneficiary Added/Updated Successfully',
//                                 style: TextStyle(fontSize: smallTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.normal),
//                               ));
//                         }),
//                         actions: [
//                           TextButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                                 setState(() {
//                                   addBeneficiary(state.data);
//                                   print('success');
//                                   // BeneficiaryResponse beneficiaryResponse= state.data;
//                                   // List<BeneficiaryResponseDetails> beneficiaryDetails=beneficiaryResponse.details!;
//                                   // beneficiaryDetails
//                                   //     .add(BeneficiaryResponseDetails(
//                                   //   name: nameText,
//                                   //   accountNumber: accountNumberText,
//                                   //   bankBranchName: branchName,
//                                   //   bankName:bankBranchResponseDetails.bank
//                                   //
//                                   // ));
//                                   nameController.clear();
//                                   accountNumberController.clear();
//                                 });
//                               },
//                               child: Text(
//                                 AppLocalizations.of(context)!.ok,
//                                 style: const TextStyle(fontSize: smallTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.normal),
//                               ))
//                         ],
//                       ),
//                     ));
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
//         }
//       },
//       child: Padding(
//         padding: const EdgeInsets.all(halfMargin),
//         child: SizedBox(
//           height: MediaQuery.of(context).size.height * 0.8,
//           child: Card(
//             shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
//             child: Padding(
//               padding: const EdgeInsets.all(halfMargin),
//               child: Column(
//                 children: [
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   accountHolderNameField(),
//                   accountNumberField(),
//                   selectBranchField(),
//                   submitButton(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget accountHolderNameField() {
//     return Padding(
//       padding: const EdgeInsets.all(halfMargin),
//       child: AppTextField(
//         label: Strings.enterName,
//         keyboardType: TextInputType.text,
//         controller: nameController,
//         maxLines: 1,
//         hasError: nameHolderError,
//         errorText: nameHolderError ? nameErrorMsg : "",
//         onChanged: (value) {
//           nameText = value;
//           setState(() {
//             nameHolderError = false;
//           });
//         },
//       ),
//     );
//   }
//
//   Widget accountNumberField() {
//     return Padding(
//       padding: const EdgeInsets.all(halfMargin),
//       child: AppTextField(
//         label: Strings.enterAccountNumber,
//         keyboardType: TextInputType.text,
//         controller: accountNumberController,
//         hasError: accountNumberError,
//         maxLines: 1,
//         errorText: accountNumberError ? accountNumberErrorMsg : "",
//         onChanged: (value) {
//           accountNumberText = value;
//           setState(() {
//             accountNumberError = false;
//           });
//         },
//       ),
//     );
//   }
//
//   Widget selectBranchField() {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           Navigator.of(context).push(MaterialPageRoute(
//               builder: (context) => SelectBranchView(
//                     bankBranchDetails: branchSelected,
//                   )));
//         });
//       },
//       child: Padding(
//         padding: const EdgeInsets.all(halfMargin),
//         child: Container(
//           height: 50,
//           decoration: BoxDecoration(
//             borderRadius: const BorderRadius.all(
//               Radius.circular(15),
//             ),
//             // color: Palette.white,
//             color: Theme.of(context).colorScheme.background,
//             border: Border.all(
//               color: Palette.grey,
//               width: 1,
//             ),
//           ),
//           child: Expanded(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       branchName ?? "",
//                       maxLines: 1,
//                       style: const TextStyle(
//                         fontFamily: Strings.fontFamily,
//                         fontSize: smallTextSize,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 20,
//                   width: 20,
//                   child: Icon(
//                     Icons.arrow_drop_down,
//                     size: 20,
//                   ),
//                 ),
//                 const SizedBox(
//                   width: 5,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   branchSelected(CoopBranchResponseDetails data) {
//     setState(() {
//       coopBranchResponseDetails = data;
//       branchName = coopBranchResponseDetails.name ?? "";
//     });
//   }
//
//   Widget submitButton() {
//     return BlocBuilder<AddBeneficiaryBloc, ApiResponseState>(
//       builder: (context, state) {
//         return GestureDetector(
//           onTap: () {
//             setState(() {
//               nameHolderError = !nameValidation(nameController.text.toString());
//               accountNumberError = !accountNumberValidation(accountNumberController.text.toString());
//
//               if (!nameHolderError && !accountNumberError) {
//                 if (branchName == "Select Branch") {
//                   Toastutils.showToast("Branch not selected");
//                 } else {
//                   if (widget.edit) {
//                     beneficiaryDetail = BeneficiaryResponseDetails(
//                       name: nameText,
//                       accountNumber: accountNumberText,
//                       bankBranchId: coopBranchResponseDetails.id.toString(),
//                       id: beneficiaryEditDetails.id,
//                       bankName: beneficiaryEditDetails.bankName,
//                       bankBranchName: coopBranchResponseDetails.name,
//                       branchCode: coopBranchResponseDetails.branchCode,
//                       bankId: coopBranchResponseDetails.bankId,
//                     );
//                     context.read<UpdatedBeneficiaryBloc>().add(UpdateBeneficiary(beneficiaryDetail));
//                   } else {
//                     beneficiaryDetail = BeneficiaryResponseDetails(
//                         name: nameController.text,
//                         accountNumber: accountNumberController.text,
//                         bankBranchId: coopBranchResponseDetails.id.toString());
//                     context.read<AddBeneficiaryBloc>().add(AddBeneficiary(beneficiaryDetail));
//                   }
//                 }
//               } else {
//                 print('invalid');
//               }
//             });
//           },
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: CustomButton(
//               titleName: widget.edit ? Strings.update : Strings.submit,
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   void addBeneficiary(BeneficiaryResponse data) {
//     beneficiaryResponseDetails = data.details!;
//     widget.addedBeneficiaryDetail(beneficiaryResponseDetails);
//     Navigator.of(context).pop();
//   }
// }
