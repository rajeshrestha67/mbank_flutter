import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import '../../configs/Palette.dart';
import '../../network/ErrorHandler.dart';
import '../custom/CustomEditTextField/AppTextField.dart';
import '../custom/customButton/CustomProceedButton.dart';
import 'bloc/BeneficiaryBloc.dart';
import 'bloc/BeneficiaryEvent.dart';

class SelectBeneficiaryView extends StatefulWidget {
  const SelectBeneficiaryView({
    Key? key,
  }) : super(key: key);

  @override
  State<SelectBeneficiaryView> createState() => _SelectBeneficiaryViewState();
}

class _SelectBeneficiaryViewState extends State<SelectBeneficiaryView> {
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
                      beneficiaryRepository:
                          context.read<BeneficiaryRepository>(),
                    )..add(BeneficiaryRequest()))
          ],
          child: BeneficiaryPage(
            onAccountHolderName: (String) {},
            onAccountNumber: (String) {},
            onBranch: (String) {},
          )),
    );
  }
}

class BeneficiaryPage extends StatefulWidget {
  final Function(String) onAccountHolderName;
  final Function(String) onAccountNumber;
  final Function(String) onBranch;

  const BeneficiaryPage(
      {Key? key,
      required this.onAccountHolderName,
      required this.onAccountNumber,
      required this.onBranch})
      : super(key: key);

  @override
  State<BeneficiaryPage> createState() => _BeneficiaryPageState();
}

class _BeneficiaryPageState extends State<BeneficiaryPage> {
  bool showBeneficiaryView = true;
  bool addBeneficiaryView = false;
  bool addFloatingActionButton = true;

  //add Beneficiary View Data
  String _chosenValue = '';
  String accountNumberText = '';
  String nameText = '';

  String nameErrorMsg = "";
  String accountNumberErrorMsg = "";

  //add Beneficiary View Data

  //Listview Selected Data
  String selectedAccountNumber = "";
  String selectedAccountHolderName = "";
  String selectedBranch = "";

  //Listview Selected Data

  final TextEditingController nameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  bool nameHolderError = false;
  bool accountNumberError = false;

  // List<BeneficiaryModel> beneficiaryModel = [];
  var selectBeneficiaryBranch = [
    'Head Office',
    'Dahachok Service Center',
    'Shubhatara Service Center',
    'Newroad Service Center',
    'Dhunibesi Service Center',
  ];

  List<BeneficiaryResponseDetails> beneficiaryResponseDetails = [];

  @override
  void initState() {
    super.initState();
    _chosenValue = selectBeneficiaryBranch[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: floatingActionView(),
        body: SafeArea(
          child: Container(
            color: Palette.getBackgroundColorWithOpacity(),
            child: Column(
              children: [
                const AppToolbarView(
                  titleName: Strings.selectBeneficiary,
                ),
                mainContextView(),
              ],
            ),
          ),
        ));
  }

  Widget floatingActionView() {
    return Visibility(
      visible: addFloatingActionButton,
      child: FloatingActionButton(
        onPressed: () {
          setState(() {
            addBeneficiaryView = true;
            showBeneficiaryView = false;
            addFloatingActionButton = false;
          });
        },
        foregroundColor: Palette.white,
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }

  Widget mainContextView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))),
          child: SingleChildScrollView(
            child: Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  showBeneficiaryListView(),
                  showAddBeneficiaryView(),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget showBeneficiaryListView() {
    return Visibility(
      visible: showBeneficiaryView,
      child: Column(
        children: [
          searchView(),
          const SizedBox(
            height: 10,
          ),
          beneficiaryListView(),
        ],
      ),
    );
  }

  Widget beneficiaryListView() {
    return BlocBuilder<BeneficiaryBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          return const CircularProgressIndicator();
        } else if (state.status == Status.completed) {
          return showListView(state.data);
        } else if (state.status == Status.error) {
          ErrorHandler.handleError(state.exception);
          return Container();
        } else {
          return Container();
        }
      },
    );
  }

  Widget showListView(BeneficiaryResponse data) {
    beneficiaryResponseDetails = data.details!;

    return ListView.builder(
        shrinkWrap: true,
        itemCount: beneficiaryResponseDetails!.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                //accountNumber
                selectedAccountNumber =
                    beneficiaryResponseDetails[index].accountNumber ?? "";
                //name
                selectedAccountHolderName =
                    beneficiaryResponseDetails[index].name ?? "";
                //branch
                selectedBranch =
                    beneficiaryResponseDetails[index].bankBranchName ?? "";

                //name
                widget.onAccountHolderName(selectedAccountHolderName);
                //accountNumber
                widget.onAccountNumber(selectedAccountNumber);
                //branch
                widget.onBranch(selectedBranch);

                Navigator.of(context).pop();
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    color: Palette.liteGrey),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(halfMargin),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                beneficiaryResponseDetails[index].name ?? "",
                                style: const TextStyle(
                                    fontSize: mediumTextSize,
                                    fontFamily: Strings.fontFamily,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                beneficiaryResponseDetails[index]
                                        .accountNumber ??
                                    "",
                                style: const TextStyle(
                                    fontSize: regularTextSize,
                                    fontFamily: Strings.fontFamily,
                                    fontWeight: FontWeight.normal),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                beneficiaryResponseDetails[index]
                                        .bankBranchName ??
                                    "",
                                style: const TextStyle(
                                    fontSize: regularTextSize,
                                    fontFamily: Strings.fontFamily,
                                    fontWeight: FontWeight.normal),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                beneficiaryResponseDetails[index].bankName ??
                                    "",
                                style: TextStyle(
                                    fontSize: regularTextSize,
                                    fontFamily: Strings.fontFamily,
                                    fontWeight: FontWeight.normal),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(
                            width: 5,
                          ),
                          GestureDetector(
                              onTap: () {
                                setState(() {
                                  showBeneficiaryView = false;
                                  addBeneficiaryView = true;
                                  nameText =
                                      beneficiaryResponseDetails[index].name ??
                                          "";
                                  accountNumberText =
                                      beneficiaryResponseDetails[index]
                                              .accountNumber ??
                                          "";
                                  _chosenValue =
                                      beneficiaryResponseDetails[index]
                                              .bankBranchName ??
                                          "";
                                });
                              },
                              child: const Icon(
                                Icons.edit,
                                size: 25,
                              )),
                          const SizedBox(
                            width: 10,
                          ),
                          GestureDetector(
                              onTap: () {
                                setState(() {
                                  showDialog(
                                      context: context,
                                      builder: (context) => Padding(
                                            padding: const EdgeInsets.all(15.0),
                                            child: AlertDialog(
                                              insetPadding: EdgeInsets.zero,
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  8))),
                                              title: const Text(
                                                "Are You Sure?",
                                                style: TextStyle(
                                                    fontSize: mediumTextSize,
                                                    fontFamily:
                                                        Strings.fontFamily,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              content:
                                                  Builder(builder: (context) {
                                                var width =
                                                    MediaQuery.of(context)
                                                        .size
                                                        .width;

                                                return SizedBox(
                                                    width: width,
                                                    child: const Text(
                                                      'Do you really want to delete?',
                                                      style: TextStyle(
                                                          fontSize:
                                                              smallTextSize,
                                                          fontFamily: Strings
                                                              .fontFamily,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    ));
                                              }),
                                              actions: [
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop();
                                                    },
                                                    child: const Text(
                                                      'Cancel',
                                                      style: TextStyle(
                                                          fontSize:
                                                              smallTextSize,
                                                          fontFamily: Strings
                                                              .fontFamily,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    )),
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop();
                                                      setState(() {
                                                        beneficiaryResponseDetails
                                                            .removeAt(index);
                                                      });
                                                    },
                                                    child: const Text(
                                                      'OK',
                                                      style: TextStyle(
                                                          fontSize:
                                                              smallTextSize,
                                                          fontFamily: Strings
                                                              .fontFamily,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    ))
                                              ],
                                            ),
                                          ));
                                });
                              },
                              child: const Icon(
                                Icons.delete,
                                size: 25,
                              )),
                          const SizedBox(
                            width: 5,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }

  Widget searchView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.all(10.0),
        height: 35,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Palette.liteGrey),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Icon(
                Icons.search_outlined,
                color: Palette.primaryColor,
                size: 20,
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      labelStyle:
                          TextStyle(fontSize: 12, color: Palette.primaryColor),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      hintStyle: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.w300,
                      ),
                      hintText: Strings.searchNameAndAccount),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget showAddBeneficiaryView() {
    return Visibility(
      visible: addBeneficiaryView,
      child: Column(
        children: [
          Padding(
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
          ),
          Padding(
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
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
                margin: const EdgeInsets.all(10.0),
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    border: Border.all(
                      color: Palette.grey,
                      width: 1,
                    )),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2(
                    value: _chosenValue,
                    isExpanded: true,
                    items: selectBeneficiaryBranch.map((String item) {
                      return DropdownMenuItem(
                          value: item,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              item,
                              style: const TextStyle(
                                  color: Palette.black,
                                  fontFamily: Strings.fontFamily,
                                  fontSize: smallTextSize,
                                  fontWeight: FontWeight.normal),
                            ),
                          ));
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _chosenValue = newValue!;
                      });
                    },
                  ),
                )),
          ),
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
                                var width = MediaQuery.of(context).size.width;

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
                                        beneficiaryResponseDetails
                                            .add(BeneficiaryResponseDetails(
                                          name: nameText,
                                          accountNumber: accountNumberText,
                                        ));
                                        nameController.clear();
                                        accountNumberController.clear();
                                        addBeneficiaryView = false;
                                        showBeneficiaryView = true;
                                        addFloatingActionButton = true;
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
    );
  }

  void accountNumberData(String data) {
    setState(() {
      accountNumberText = data;
    });
  }

  nameData(String data) {
    setState(() {
      nameText = data;
    });
  }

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
}
