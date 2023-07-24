import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/ui/beneficiary/bloc/BeneficiaryBloc.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../bankBranch/SelectBranchView.dart';
import '../custom/CustomEditTextField/AppTextField.dart';
import '../custom/appToolbar/AppToolbar.dart';
import '../custom/customButton/CustomProceedButton.dart';
import 'bloc/BeneficiaryEvent.dart';

class AddBeneficiaryView extends StatefulWidget {
  final List<BeneficiaryResponseDetails> beneficiaryResponseDetails;

  const AddBeneficiaryView({Key? key, required this.beneficiaryResponseDetails}) : super(key: key);

  @override
  State<AddBeneficiaryView> createState() => _AddBeneficiaryViewState();
}

class _AddBeneficiaryViewState extends State<AddBeneficiaryView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider<BeneficiaryRepository>(
              create: (context)=> BeneficiaryRepository()),
        ],
        child: MultiBlocProvider(
         providers: [
            BlocProvider<AddBeneficiaryBloc>(
                create: (context)=>BeneficiaryBloc(
                    beneficiaryRepository: context.read<BeneficiaryRepository>()
                )
            ),
          ],
              child: AddUpdateBeneficiaryPage(beneficiaryResponseDetails:widget.beneficiaryResponseDetails),
        ));
  }
}


class AddUpdateBeneficiaryPage extends StatefulWidget {
  final List<BeneficiaryResponseDetails> beneficiaryResponseDetails;

  const AddUpdateBeneficiaryPage({Key? key, required this.beneficiaryResponseDetails})
      : super(key: key);

  @override
  State<AddUpdateBeneficiaryPage> createState() => _AddUpdateBeneficiaryPageState();
}

class _AddUpdateBeneficiaryPageState extends State<AddUpdateBeneficiaryPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  bool nameHolderError = false;
  bool accountNumberError = false;

  String nameErrorMsg = "";
  String accountNumberErrorMsg = "";

  //add Beneficiary View Data
  late BeneficiaryResponseDetails _chosenValue;
  String accountNumberText = '';
  String nameText = '';
  String branchName = 'Select Branch';
  List<BeneficiaryResponseDetails> beneficiaryDetails = [];

  bool nameValidation(String name) {
    if (name.isEmpty) {
      nameErrorMsg = "Empty Name Field";
      return false;
    } else if (name.split(" ").length == 1) {
      nameErrorMsg = "Enter Full Name";
      return false;
    } else {
      return true;
    }
  }

  bool accountNumberValidation(String accountNumber) {
    if (accountNumber.isEmpty) {
      accountNumberErrorMsg = "Empty Account Number Field";
      return false;
    } else {
      return true;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    beneficiaryDetails = widget.beneficiaryResponseDetails;
    _chosenValue = beneficiaryDetails[0];
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BeneficiaryRepository>(
            create: (context) => BeneficiaryRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<BeneficiaryBloc>(
              create: (context) => BeneficiaryBloc(
                  beneficiaryRepository: context.read<BeneficiaryRepository>()))
        ],
        child: Scaffold(
            body: SafeArea(
          child: Container(
            color: Palette.getBackgroundColorWithOpacity(),
            child: Column(
              children: [
                const AppToolbarView(
                  titleName: Strings.addBeneficiary,
                ),
                mainView(),
              ],
            ),
          ),
        )),
      ),
    );
  }

  Widget mainView() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))),
          child: Column(
            children: [
              accountHolderNameField(),
              accountNumberField(),
              selectBranchField(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    nameHolderError =
                        !nameValidation(nameController.text.toString());
                    accountNumberError = !accountNumberValidation(
                        accountNumberController.text.toString());

                    if (!nameHolderError && !accountNumberError) {
                      showDialog(
                          context: context,
                          builder: (context) => Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: AlertDialog(
                                  insetPadding: EdgeInsets.zero,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8))),
                                  title: const Text(
                                    "Beneficiary Added/Updated",
                                    style: TextStyle(
                                        fontSize: mediumTextSize,
                                        fontFamily: Strings.fontFamily,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  content: Builder(builder: (context) {
                                    var width =
                                        MediaQuery.of(context).size.width;

                                    return SizedBox(
                                        width: width,
                                        child: const Text(
                                          'Beneficiary Added/Updated Successfully',
                                          style: TextStyle(
                                              fontSize: smallTextSize,
                                              fontFamily: Strings.fontFamily,
                                              fontWeight: FontWeight.normal),
                                        ));
                                  }),
                                  actions: [
                                    TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                          setState(() {
                                            context.read<BeneficiaryBloc>().add(AddBeneficiary(beneficiaryDetails));
                                            widget.beneficiaryResponseDetails
                                                .add(BeneficiaryResponseDetails(
                                              name: nameText,
                                              accountNumber: accountNumberText,
                                            ));
                                            nameController.clear();
                                            accountNumberController.clear();
                                          });
                                        },
                                        child: Text(
                                          Strings.ok,
                                          style: const TextStyle(
                                              fontSize: smallTextSize,
                                              fontFamily: Strings.fontFamily,
                                              fontWeight: FontWeight.normal),
                                        ))
                                  ],
                                ),
                              ));
                    } else {
                      print('invalid');
                    }
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomProceedButton(
                    titleName: Strings.submit,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget accountHolderNameField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: Container(
        margin: const EdgeInsets.all(halfMargin),
        child: AppTextField(
          label: Strings.enterName,
          keyboardType: TextInputType.text,
          controller: nameController,
          maxLines: 1,
          hasError: nameHolderError,
          errorText: nameHolderError ? nameErrorMsg : "",
          onChanged: (value) {
            nameText = value;
            setState(() {
              nameHolderError = false;
            });
          },
        ),
      ),
    );
  }

  Widget accountNumberField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: Container(
        margin: const EdgeInsets.all(halfMargin),
        child: AppTextField(
          label: Strings.enterAccountNumber,
          keyboardType: TextInputType.text,
          controller: accountNumberController,
          hasError: accountNumberError,
          maxLines: 1,
          errorText: accountNumberError ? accountNumberErrorMsg : "",
          onChanged: (value) {
            accountNumberText = value;
            setState(() {
              accountNumberError = false;
            });
          },
        ),
      ),
    );
  }

  Widget selectBranchField() {
    return GestureDetector(
        onTap: () {
          setState(() {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => SelectBranchView(
                  onBranchSeleted: branchSelected,
                )));
          });

        },
        child: Padding(
          padding: const EdgeInsets.all(halfMargin),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(4),
              ),
              color: Palette.white,
              border: Border.all(
                color: Palette.grey,
                width: 1,
              ),
            ),
            child: Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        branchName,
                        maxLines: 1,
                        style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: smallTextSize,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                    width: 20,
                    child: Icon(
                      Icons.arrow_drop_down,
                      size: 20,
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
  }
  branchSelected(String data) {
    setState(() {
      branchName = data;

    });
  }
  // Widget branchSelectField() {
  //   return Padding(
  //     padding: const EdgeInsets.all(8.0),
  //     child: Container(
  //         margin: const EdgeInsets.all(10.0),
  //         height: 50,
  //         decoration: BoxDecoration(
  //             borderRadius: const BorderRadius.all(Radius.circular(4)),
  //             border: Border.all(
  //               color: Palette.grey,
  //               width: 1,
  //             )),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton2<BeneficiaryResponseDetails>(
  //             value: _chosenValue,
  //             isExpanded: true,
  //             onChanged: (newValue) {
  //               setState(() {
  //                 _chosenValue = newValue!;
  //               });
  //             },
  //             items: beneficiaryDetails.map<DropdownMenuItem<BeneficiaryResponseDetails>>((BeneficiaryResponseDetails item) {
  //               return DropdownMenuItem(
  //                   value: item,
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(8.0),
  //                     child: Text(
  //                       item.name ?? "",
  //                       style: const TextStyle(
  //                           color: Palette.black,
  //                           fontFamily: Strings.fontFamily,
  //                           fontSize: smallTextSize,
  //                           fontWeight: FontWeight.normal),
  //                     ),
  //                   ));
  //             }).toList(),
  //           ),
  //         )),
  //   );
  // }
}
