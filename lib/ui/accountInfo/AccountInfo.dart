import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';


class AccountInfoView extends StatefulWidget {
  const AccountInfoView({Key? key}) : super(key: key);

  @override
  State<AccountInfoView> createState() => _AccountInfoViewState();
}

class _AccountInfoViewState extends State<AccountInfoView>
    with TickerProviderStateMixin {
   TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Palette.getBackgroundColorWithOpacity(),
          ),
          child: Column(
            children: [
              const AppToolbarView(titleName: Strings.profile),
              mainProfileView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainProfileView() {
    return SizedBox(
      child: Column(
        children: [
          profileDetailView(),
          configureTabLayout(),
        ],
      ),
    );
  }

  Widget profileDetailView() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        width: double.maxFinite,
        decoration: const BoxDecoration(
          color: Palette.white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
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
                    radius: 50, // Adjusted radius value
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
            const Text(
              Strings.customerNameTest,
              style: TextStyle(
                color: Palette.textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text(
              Strings.customerNumberTest,
              style: TextStyle(
                color: Palette.textColor,
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 60,
              width: double.maxFinite,
              decoration: const BoxDecoration(
                color: Palette.primaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Container(
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Palette.white,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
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

  Widget configureTabLayout() {
    return Column(
      children: [
        Container(
          color: Palette.white,
          child: Align(
            alignment: Alignment.center,
            child: TabBar(
              controller: _tabController,
              labelColor: Palette.textColor,
              isScrollable: false,
              indicatorColor: Palette.primaryColor,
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
          child: TabBarView(
            controller: _tabController,
            children:  [
              generalInfo(),
              const Text('Account List'),
              const Text('Contact Us'),
            ],
          ),
        ),
      ],
    );
  }

  Widget generalInfo() {
    return Container(
      color: Palette.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              right: 10.0,
              top: 10.0,
              bottom: 10.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children:  [
                const Icon(
                  Icons.account_circle_outlined,
                  size: 30,
                  color: Palette.primaryColor,
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        Strings.personalDetails,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        'Phone Number, Name, Address etc.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          color: Palette.grey,
                        ),
                        maxLines: 4,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_outlined,
                  size: 30,
                  color: Palette.primaryColor,
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: Palette.grey.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: const [
                  Text(
                    'name:' + Strings.customerNameTest,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
