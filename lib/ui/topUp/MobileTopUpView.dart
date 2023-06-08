import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/CustomToolBar/CustomToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';

class MobileTopupView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const MobileTopupView({Key? key, required this.categoryDetails})
      : super(key: key);

  @override
  State<MobileTopupView> createState() =>
      _MobileTopupViewState(this.categoryDetails);
}

class _MobileTopupViewState extends State<MobileTopupView> {
  CategoryDetails categoryDetails;
  final List<int> rangeData=[20,50,100,200,500,100];
  String selectedValue='';
  int selectedIndex = -1;



  _MobileTopupViewState(this.categoryDetails);

  @override
  void initState() {
    super.initState();
  }

  getData() async {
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
            SizedBox(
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
            servicesTypes(),
            disclaimerContactText(),
            const SizedBox(
              height: 20,
            ),
            amountRangeField(),
            buttonProceed(),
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

  Widget servicesTypes() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 10, right: 10),
            height: 30,
            width: 35,
            decoration: BoxDecoration(
                color: Palette.white,
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                boxShadow: [
                  BoxShadow(
                      spreadRadius: 1,
                      color: Palette.boxShadowColor.withOpacity(0.2))
                ]),
            child: Image.asset(
              'assets/images/img_coop_logo.png',
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              Strings.smartCell,
              style: TextStyle(
                  color: Palette.primaryColor,
                  fontSize: 12,
                  fontWeight: FontWeight.normal),
            ),
          )
        ],
      ),
    );
  }

  Widget disclaimerContactText() {
    return const Padding(
      padding: EdgeInsets.all(10.0),
      child: Text(Strings.disclaimerContactList,
          style: TextStyle(
              color: Palette.disclaimerColor,
              fontSize: 10,
              fontWeight: FontWeight.normal)),
    );
  }

  Widget amountRangeField() {

    return Padding(
      padding: const EdgeInsets.only(left: 10.0,right: 10,top: 5,bottom: 20),
      child: Column(
        children: [
          //amountField
          Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(Strings.amount),
            const SizedBox(
              height: 5,
            ),
            Container(
                  height: 50.0,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child:  TextField(
                    controller: TextEditingController(text: selectedValue),
                    enabled: false,
                    onChanged: (value) {
                      setState(() {
                        selectedValue = value;

                      });
                    },
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 10.0,
                      ),
                    ),
                  ),
                ),
          ],
        ),
          const SizedBox(
            height: 5,
          ),

          //amount range
        Container(
          height: 50,
          margin: const EdgeInsets.all(10.0),


          child: ListView.builder(
            itemCount: rangeData.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (BuildContext context, int index) {
              return  GestureDetector(
                onTap: (){
                  setState(() {
                    selectedValue=rangeData[index].toString();
                    selectedIndex = index;

                  });
                },
                child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 25,
                      width: 100,
                      decoration: BoxDecoration(
                          color: selectedIndex==index?Palette.primaryColor:Palette.white,
                          borderRadius: const BorderRadius.all(Radius.circular(6)),
                          border: Border.all(color: Palette.primaryColor,width: 1.0)
                      ),
                      child:  Center(
                        child: Text(rangeData[index].toString(),style:  TextStyle(color:selectedIndex==index?Palette.white: Palette.textColor,fontSize: 14,fontWeight: FontWeight.normal),),
                      ),
                    ),


                ),
              );

            },),
        ),
        ],
      ),
    );
  }

  Widget buttonProceed() {
    return Container(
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
