import 'package:flutter/cupertino.dart';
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
        child: FloatingActionButton(
          onPressed: () {},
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
                titleName: 'Select Beneficiary',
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
      child: Card(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8))),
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
                  color: Palette.ltGrey),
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
                                
                              },
                              child: const Icon(
                                Icons.edit,
                                size: 25,
                              )),
                          const SizedBox(
                            width: 10,
                          ),
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                beneficiaryModel.removeAt(index);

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
            color: Palette.ltGrey),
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
                      hintText: 'Search Name and Account Number'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget showAddBeneficiaryView() {
    return Column(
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
                child: DropdownButton(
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
                  value: _chosenValue,
                  icon: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.keyboard_arrow_down),
                  ),
                  isExpanded: true,
                ),
              )),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              if (accountNumberText.isNotEmpty && nameText.isNotEmpty) {
                beneficiaryModel.add(BeneficiaryModel(
                    name: nameText,
                    accountNumber: accountNumberText,
                    branchName: _chosenValue));
                print('proceed');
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
