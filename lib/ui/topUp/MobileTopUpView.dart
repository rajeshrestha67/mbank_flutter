import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/CustomToolBar/CustomToolbar.dart';

class TopUpView extends StatefulWidget {
  const TopUpView({Key? key}) : super(key: key);

  @override
  State<TopUpView> createState() => _TopUpViewState();
}

bool _isObscure = false;
String balance = Strings.npr + ' 99900';
IconData iconData = _isObscure ? Icons.visibility_off : Icons.visibility;
String selectAccountValue = '';

var accountLists = [
  'appdemoaccount',
  'Saving Account',
  'Loan Account',
];

class _TopUpViewState extends State<TopUpView> {
  void toggleObscure() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectAccountValue = accountLists[0];
  }

  String getText() {
    if (_isObscure) {
      return Strings.balanceInvisible;
    }
    // Return your original text here
    return balance;
  }

  String getAccountText(String item) {
    if (_isObscure) {
      return Strings.accountNumberInvisible;
    }
    // Return your original text here
    return item;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.primaryColor.withOpacity(0.1),
          child: Column(
            children: [
              const CustomToolbarView(titleName: Strings.topUp),
              mobileTopUpMainView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mobileTopUpMainView() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            firstCardView(),
            recentTransactionView(),
          ],
        ),
      ),
    );
  }

  Widget firstCardView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        margin: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
        width: double.infinity,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            color: Palette.white),
        child: Column(
          children: [
            selectAccount(),
            const SizedBox(
              height: 10,
            ),
            mobileNumberField(),
            const Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(Strings.disclaimerContactList,
                  style: TextStyle(
                      color: Palette.disclaimerColor,
                      fontSize: 10,
                      fontWeight: FontWeight.normal)),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              margin: const EdgeInsets.only(
                  top: 10.0, right: 10.0, left: 10.0, bottom: 30.0),
              height: 45,
              decoration: const BoxDecoration(
                color: Palette.primaryColor,
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              child: const Center(
                child: Text(
                  Strings.next,
                  style: TextStyle(
                      color: Palette.white,
                      fontSize: 18,
                      fontWeight: FontWeight.normal),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget selectAccount() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        height: 90,
        margin: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            border: Border.all(width: 0.2, color: Palette.black)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            accountFirstColumn(),
            const SizedBox(
              height: 5,
            ),
            accountSecondColum(),
          ],
        ),
      ),
    );
  }

  Widget accountFirstColumn() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Text(
                    getText(),
                    style: const TextStyle(
                        color: Palette.black,
                        fontSize: Dimens.mediumTextSize,
                        fontWeight: FontWeight.normal),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: toggleObscure,
                    child: Icon(
                      iconData,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              child: Container(
                height: 30,
                color: Palette.primaryColor,
                child: const Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 15.0, right: 15.0, top: 5.0, bottom: 5.0),
                    child: Text(
                      Strings.primary,
                      style: TextStyle(
                          color: Palette.white,
                          fontSize: Dimens.regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget accountSecondColum() {
    return Expanded(
      child: Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 10.0, bottom: 10.0),
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              items: accountLists.map((String item) {
                return DropdownMenuItem(
                    value: item,
                    child: Text(
                      getAccountText(item),
                      style: const TextStyle(
                          color: Palette.black,
                          fontSize: Dimens.mediumTextSize,
                          fontWeight: FontWeight.normal),
                    ));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectAccountValue = newValue!;
                });
              },
              value: selectAccountValue,
              icon: const Icon(Icons.keyboard_arrow_down),
              isExpanded: true,
            ),
          )),
    );
  }

  Widget mobileNumberField() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(Strings.mobileNumber),
          const SizedBox(
            height: 5,
          ),
          //Textfield and contact access icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  height: 50.0,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 10.0,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset('assets/icons/ic_phonebook.png',
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                            color: Palette.primaryColor),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              Container(
                height: 40,
                width: 40,
                decoration: const BoxDecoration(
                    color: Palette.primaryColor,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomRight: Radius.circular(8))),
                child: Image.asset('assets/icons/ic_phonebook.png',
                    fit: BoxFit.contain,
                    width: 25,
                    height: 25,
                    color: Palette.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget recentTransactionView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 500,
        margin: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              Strings.recentTransactions,
              style: TextStyle(color: Palette.primaryColor),
            ),
            Divider(
              color: Colors.black,
            )
          ],
        ),
      ),
    );
  }
}
