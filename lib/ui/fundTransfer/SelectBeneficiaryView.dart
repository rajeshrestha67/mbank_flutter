import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/CustomEditTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import '../../configs/Palette.dart';
import '../custom/customButton/CustomProceedButton.dart';
import 'BeneficiaryModel.dart';

class SelectBeneficiaryView extends StatefulWidget {
  const SelectBeneficiaryView({Key? key}) : super(key: key);

  @override
  State<SelectBeneficiaryView> createState() => _SelectBeneficiaryViewState();
}

class _SelectBeneficiaryViewState extends State<SelectBeneficiaryView> {
  bool showBeneficiaryView = true;
  bool addBeneficiaryView = false;
  bool addFloatingActionButton = true;
  String _chosenValue = '';
  String accountNumberText = '';
  String nameText = '';
  final TextEditingController nameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  // late BeneficiaryModel beneficiaryModel;

  List<BeneficiaryModel> beneficiaryModel = [];
  var selectBeneficiaryBranch = [
    'Head Office',
    'Dahachok Service Center',
    'Shubhatara Service Center',
    'Newroad Service Center',
    'Dhunibesi Service Center',
  ];

  bool nameError = false;
  bool accountNumberError = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _chosenValue = selectBeneficiaryBranch[0];
  }

  void isValidation(bool isValidated) {
    setState(() {
      accountNumberError = isValidated;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Visibility(
        visible: addFloatingActionButton,
        child: FloatingActionButton(
          onPressed: () {
            setState(() {
              addBeneficiaryView = true;
              showBeneficiaryView = false;
              addFloatingActionButton = false;
            });
          },
          child: Icon(
            Icons.add,
          ),
          foregroundColor: Palette.white,
        ),
      ),
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              const AppToolbarView(
                titleName: Strings.selectBeneficiary,
              ),
              mainCardView(),
            ],
          ),
        ),
      ),
    );
    return const Placeholder();
  }

  Widget mainCardView() {
    return Expanded(
        child: SingleChildScrollView(
      child: Column(
        children: [
          cardView(),
        ],
      ),
    ));
  }

  Widget cardView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: MediaQuery.of(context).size.height*0.8,
        child: Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))),
          child: SingleChildScrollView(
            child: Expanded(
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  showBeneficiaryListView(),
                  showAddBeneficiaryView(),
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
    return ListView.builder(
        shrinkWrap: true,
        itemCount: beneficiaryModel.length,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return Padding(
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
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(beneficiaryModel[index].name),
                                Text(beneficiaryModel[index].accountNumber),
                                Text(beneficiaryModel[index].branchName),
                                Text(Strings.appName),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      child: Row(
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
                                  nameText = beneficiaryModel[index].name;
                                  accountNumberText =
                                      beneficiaryModel[index].accountNumber;
                                  _chosenValue =
                                      beneficiaryModel[index].branchName;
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
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(8))),
                                              title: const Text(
                                                "Are You Sure?",
                                                style: TextStyle(
                                                    fontSize: mediumTextSize,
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
                                                    child: Text(
                                                      'Do you really want to delete?',
                                                      style: TextStyle(
                                                          fontSize:
                                                              smallTextSize,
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
                                                    child: Text(
                                                      'Cancel',
                                                      style: TextStyle(
                                                          fontSize:
                                                              smallTextSize,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    )),
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop();
                                                      setState(() {
                                                        beneficiaryModel
                                                            .removeAt(index);
                                                      });
                                                    },
                                                    child: Text(
                                                      'OK',
                                                      style: TextStyle(
                                                          fontSize:
                                                              smallTextSize,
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
                      ),
                    )
                  ],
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
                        fontFamily: "OpenSans",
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
          CustomEditTextField(
            labelName: Strings.enterName,
            keyboardType: TextInputType.text,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.singleLineFormatter
            ],
            isPassword: false,
            hintText: "",
            errorMsg: 'Name is empty',
            inputData: nameData,
          ),
          CustomEditTextField(
            labelName: Strings.enterAccountNumber,
            keyboardType: TextInputType.text,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.singleLineFormatter
            ],
            isPassword: false,
            hintText: "",
            errorMsg: 'Account Number is empty',
            inputData: accountNumberData,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
                margin: const EdgeInsets.all(10.0),
                height: 40,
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
                if (accountNumberText.isNotEmpty && nameText.isNotEmpty) {
                  showDialog(
                      context: context,
                      builder: (context) => Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: AlertDialog(
                              insetPadding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8))),
                              title: const Text(
                                "Beneficiary Added/Updated",
                                style: TextStyle(
                                    fontSize: mediumTextSize,
                                    fontWeight: FontWeight.bold),
                              ),
                              content: Builder(builder: (context) {
                                var width = MediaQuery.of(context).size.width;

                                return SizedBox(
                                    width: width,
                                    child: Text(
                                      'Beneficiary Added/Updated Successfully',
                                      style: TextStyle(
                                          fontSize: smallTextSize,
                                          fontWeight: FontWeight.normal),
                                    ));
                              }),
                              actions: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                      setState(() {
                                        beneficiaryModel.add(BeneficiaryModel(
                                            name: nameText,
                                            accountNumber: accountNumberText,
                                            branchName: _chosenValue));
                                        nameController.clear();
                                        accountNumberController.clear();
                                        addBeneficiaryView = false;
                                        showBeneficiaryView = true;
                                        addFloatingActionButton = true;
                                      });
                                    },
                                    child: Text(
                                      Strings.ok,
                                      style: TextStyle(
                                          fontSize: smallTextSize,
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
}
