import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/CustomToolBar/CustomToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import '../../network/apiResponse/AccountResponse.dart';
import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';

class MobileTopupView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const MobileTopupView({Key? key, required this.categoryDetails}) : super(key: key);

  @override
  State<MobileTopupView> createState() => _MobileTopupViewState(this.categoryDetails);
}

class _MobileTopupViewState extends State<MobileTopupView> {
  CategoryDetails categoryDetails;

  _MobileTopupViewState(this.categoryDetails);

  @override
  void initState() {
    super.initState();

  }

  getData() async{
    //AccountRepository().getAllPersons();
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
          /*  Container(
              color: Colors.indigoAccent,
              height: 100,
              child: const AccountView(),
            ),*/
            Container(
              height: 100,
              child: AccountSpinnerView(
                onAccountSelected: (AccountDetail accountDetails) {
                  print("on account selected: ${accountDetails.mainCode}");
                },
              ),
            ),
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
