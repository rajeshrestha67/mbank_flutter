import 'package:flutter/material.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../custom/CustomToolBar/CustomToolbar.dart';

class ProfileDetailsView extends StatefulWidget {
  final String titleName;
  const ProfileDetailsView({Key? key, required this.titleName}) : super(key: key);

  @override
  State<ProfileDetailsView> createState() => _ProfileDetailsViewState();
}

class _ProfileDetailsViewState extends State<ProfileDetailsView>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          color: Palette.primaryColor.withOpacity(0.1),
          child: Column(
            children: [
               CustomToolbarView(titleName: widget.titleName),
              mainProfileView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainProfileView() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            profileDetailsView(),
            tabLayoutView(),
          ],
        ),
      ),
    );
  }

  Widget profileDetailsView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.only(
            top: 10.0, left: 20.0, right: 20.0, bottom: 10),
        decoration: const BoxDecoration(
          color: Palette.white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: 20,
            ),
            Stack(clipBehavior: Clip.none, children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Palette.primaryColor, width: 1),
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(3.0),
                  child: CircleAvatar(
                    radius: 100,
                    backgroundImage:
                        AssetImage('assets/images/profile_img.jpeg'),
                  ),
                ),
              ),
              Positioned(
                left: 70,
                top: 70,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(8)),
                      color: Palette.white,
                      border: Border.all(
                        color: Palette.primaryColor,
                        width: 1.5,
                      )),
                  child: const Center(
                    child: Icon(
                      Icons.add,
                      color: Palette.primaryColor,
                      size: 15,
                    ),
                  ),
                ),
              ),
            ]),
            const SizedBox(
              height: 10,
            ),
            const SizedBox(
              child: Text(
                Strings.customerNameTest,
                style: TextStyle(
                    color: Palette.textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const SizedBox(
                child: Text(
              Strings.customerNumberTest,
              style: TextStyle(
                  color: Palette.textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.normal),
            )),
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 60,
              decoration: const BoxDecoration(
                  color: Palette.primaryColor,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(12),
                      bottomLeft: Radius.circular(12))),
              child: Center(
                child: Container(
                  height: 40,
                  decoration: const BoxDecoration(
                      color: Palette.white,
                      borderRadius: BorderRadius.all(Radius.circular(8))),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.qr_code_sharp, size: 15),
                        SizedBox(
                          width: 4,
                        ),
                        Text(
                          Strings.showQr,
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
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

  Widget tabLayoutView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 500,
        child: configureTabLayout(),
      ),
    );
  }

  Widget configureTabLayout() {
    TabController _tabController = TabController(length: 3, vsync: this);
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 20.0, right: 20.0),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Palette.white,
            child: Align(
              alignment: Alignment.center,
              child: TabBar(
                controller: _tabController,
                labelColor: Palette.textColor,
                isScrollable: false,
                labelPadding: const EdgeInsets.only(left: 15.0, right: 15.0),
                indicatorColor: Palette.primaryColor,
                indicatorSize: TabBarIndicatorSize.label,
                unselectedLabelColor: Palette.grey,
                labelStyle: const TextStyle(fontSize: 12),
                tabs: const [
                  Tab(
                    text: Strings.generalInfo,
                  ),
                  Tab(
                    text: Strings.accountList,
                  ),
                  Tab(
                    text: Strings.contactUs,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: SizedBox(
              child: TabBarView(
                controller: _tabController,
                children: [
                  generalInfo(),
                  accountList(),
                  contactUsView(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget generalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Palette.white,
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Expanded(
                      flex: 1,
                      child: SizedBox(
                          child: Icon(
                        Icons.account_circle_outlined,
                        size: 30,
                        color: Palette.primaryColor,
                      )),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            Strings.personalDetails,
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            'Phone Number, Name, Address etc. ',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                color: Palette.grey),
                            maxLines: 4,
                          )
                        ],
                      ),
                    ),
                    const Expanded(
                      flex: 1,
                      child: Icon(
                        Icons.keyboard_arrow_down_outlined,
                        size: 30,
                        color: Palette.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Palette.grey.withOpacity(0.2),
                    borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: const [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          Strings.name + Strings.customerNameTest,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          Strings.address + Strings.addressTest,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          Strings.phoneNo + Strings.customerNumberTest,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          decoration: const BoxDecoration(
              color: Palette.white,
              borderRadius: BorderRadius.all(Radius.circular(12))),
          child: Padding(
            padding: const EdgeInsets.only(
                left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
            child: Row(
              children: [
                const Expanded(
                  flex: 1,
                  child: SizedBox(
                      child: Icon(
                    Icons.logout,
                    size: 30,
                    color: Palette.primaryColor,
                  )),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        Strings.logout,
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.normal),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        'Logout from this application. ',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                            color: Palette.grey),
                        maxLines: 4,
                      )
                    ],
                  ),
                ),
                const Expanded(
                  flex: 1,
                  child: Icon(
                    Icons.chevron_right,
                    size: 30,
                    color: Palette.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget accountList() {
    return ListView.builder(
        itemCount: 2,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            margin: const EdgeInsets.only(top: 20, bottom: 10),
            width: double.infinity,
            decoration: const BoxDecoration(
                color: Palette.white,
                borderRadius: BorderRadius.all(Radius.circular(12))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                const SizedBox(
                  height: 5,
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 8.0, left: 15, right: 15),
                  child: Text(
                    Strings.primaryAccount,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 8.0, left: 15, right: 15),
                  child: Text(
                    Strings.accountNo + Strings.demoAccountNo,
                    style: TextStyle(color: Palette.grey, fontSize: 12),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(
                      top: 8.0, left: 15, right: 15, bottom: 8.0),
                  child: Text(
                    Strings.branch + Strings.demoBranch,
                    style: TextStyle(color: Palette.grey, fontSize: 12),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Palette.grey.withOpacity(0.2),
                      borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12))),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8.0, right: 8.0, top: 8.0, bottom: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              //account types
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_bank_transfer.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          Strings.accountType,
                                          style: TextStyle(
                                              color: Palette.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          'SAVING',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //accrued interest
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_interest_rate.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          Strings.accruedInterest,
                                          style: TextStyle(
                                              color: Palette.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          Strings.npr + '145',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //actual balance
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_interest_rate.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          Strings.actualBalance,
                                          style: TextStyle(
                                              color: Palette.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          Strings.npr + ' 99900',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              //client code
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_interest_rate.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          Strings.clientCode,
                                          style: TextStyle(
                                              color: Palette.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          '1234',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Icon(
                                      Icons.share,
                                      color: Palette.grey,
                                      size: 20,
                                    )
                                  ],
                                ),
                              ),
                              //interest rate
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_interest_rate.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          Strings.interestRate,
                                          style: TextStyle(
                                              color: Palette.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          '8%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //available balance
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_interest_rate.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          Strings.availableBalance,
                                          style: TextStyle(
                                              color: Palette.grey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          Strings.npr + ' 999900',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  Widget contactUsView() {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 20, bottom: 10),
          width: double.infinity,
          decoration: const BoxDecoration(
              color: Palette.white,
              borderRadius: BorderRadius.all(Radius.circular(12))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Image.asset(
                  'assets/images/img_coop_logo.png',
                  height: 40,
                  width: 40,
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              const Divider(
                color: Palette.grey,
                height: 4,
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 8.0, right: 8.0, top: 8.0, bottom: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                          color: Palette.white,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(6)),
                                          border: Border.all(
                                              color: Palette.primaryColor,
                                              width: 1)),
                                      child: const Icon(
                                        Icons.call,
                                        color: Palette.primaryColor,
                                        size: 10,
                                      )),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  const Flexible(
                                    child: Text(
                                      Strings.customerNumberTest + '/01453679',
                                      style: TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                              color: Palette.white,
                                              borderRadius: const BorderRadius.all(
                                                  Radius.circular(6)),
                                              border: Border.all(
                                                  color: Palette.primaryColor,
                                                  width: 1)),
                                          child: const Icon(
                                            Icons.location_on,
                                            color: Palette.primaryColor,
                                            size: 10,
                                          ))),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  const Flexible(
                                    child: Text(
                                      'Ranjana marg, newroad',
                                      style: TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                              color: Palette.white,
                                              borderRadius: const BorderRadius.all(
                                                  Radius.circular(6)),
                                              border: Border.all(
                                                  color: Palette.primaryColor,
                                                  width: 1)),
                                          child: const Icon(
                                            Icons.web,
                                            color: Palette.primaryColor,
                                            size: 10,
                                          ))),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  const Flexible(
                                    child: Text(
                                      Strings.customerNumberTest + '/01453679',
                                      maxLines: 3,
                                      style: TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                              color: Palette.white,
                                              borderRadius: const BorderRadius.all(
                                                  Radius.circular(6)),
                                              border: Border.all(
                                                  color: Palette.primaryColor,
                                                  width: 1)),
                                          child: const Icon(
                                            Icons.web,
                                            color: Palette.primaryColor,
                                            size: 10,
                                          ))),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Flexible(
                                    child: const Text(
                                      Strings.customerNumberTest + '/01453679',
                                      style: TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

}
