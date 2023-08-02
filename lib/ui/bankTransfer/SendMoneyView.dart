import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../configs/Palette.dart';
import '../favorites/FavoritesView.dart';
import '../statementInfo/StatementView.dart';
import 'SendMoneyModel.dart';
import 'fundTransfer/FundTransferView.dart';

class SendMoneyView extends StatefulWidget {
  const SendMoneyView({Key? key}) : super(key: key);

  @override
  State<SendMoneyView> createState() => _SendMoneyViewState();
}

class _SendMoneyViewState extends State<SendMoneyView> {
  bool lastLine = true;
  List<SendMoneyModel> sendMoneyModelList = [
    SendMoneyModel(
        image: 'assets/icons/ic_send_money.png',
        title: Strings.realTimeBankTransfer,
        description: Strings.realTimeBankTransferDescription),
    SendMoneyModel(
        image: 'assets/icons/ic_send_money.png',
        title: Strings.internalFundTransfer,
        description: Strings.internalFundTransferDescription),
    SendMoneyModel(
        image: 'assets/icons/ic_favourites.png',
        title: Strings.favouriteAccount,
        description: Strings.favouriteAccountDescription),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              const AppToolbarView(
                titleName: Strings.sendMoney,
              ),
              const SizedBox(
                height: 20,
              ),
              mainView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainView() {
    return SingleChildScrollView(
      child: Expanded(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                color: Palette.white,
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: sendMoneyModelList.length,
                          itemBuilder: (BuildContext context, int index) {
                            SendMoneyModel sendMoneyModel =
                                sendMoneyModelList[index];
                            return GestureDetector(
                              onTap: () {
                                _nextPageView(index, context);
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(
                                                halfPadding),
                                            child: Image.asset(
                                              sendMoneyModel.image,
                                              height: 30,
                                              width: 30,
                                              color: Palette.primaryColor,
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                  halfPadding),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    sendMoneyModel.title,
                                                    style: regularTextStyle(
                                                        Palette.textColor,
                                                        true),
                                                  ),
                                                  const SizedBox(
                                                    height: 5,
                                                  ),
                                                  Text(
                                                    sendMoneyModel.description,
                                                    style: regularTextStyle(
                                                        Palette.textColor,
                                                        false),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Icon(
                                              Icons.arrow_forward_ios_outlined,
                                              size: 15,
                                              color: Palette.primaryColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  _nextPageView(int index, BuildContext context) {
    Widget viewPage;
    switch (index) {
      case 0:
        viewPage = const StatementInfoView();
        break;
      case 1:
        viewPage = const FundTransferView();
        break;
      case 2:
        viewPage = const FavoritesView();
        break;
      default:
        viewPage = const StatementInfoView();
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return viewPage;
    }));
  }
}
