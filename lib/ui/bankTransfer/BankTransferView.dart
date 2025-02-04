import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/InterBankTransfer.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/widget/SendMoneyListItem.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import '../../configs/Palette.dart';
import '../favorites/FavoritesView.dart';
import '../statementInfo/StatementView.dart';
import 'BankTransferOptionPojo.dart';
import 'fundTransfer/FundTransferView.dart';

class BankTransferView extends StatefulWidget {
  const BankTransferView({Key? key}) : super(key: key);

  @override
  State<BankTransferView> createState() => _BankTransferViewState();
}

class _BankTransferViewState extends State<BankTransferView> {
  late List<BankTransferOptionPojo> sendMoneyModelList;
  bool isListInitialized = false;

  void initializeSendMoneyModelList(BuildContext context) {
    sendMoneyModelList = [
      BankTransferOptionPojo(
          image: 'assets/icons/ic_bank_transfer.png',
          title: AppLocalizations.of(context)!.bankTransfer,
          description:
              AppLocalizations.of(context)!.realTimeBankTransferDescription),
      BankTransferOptionPojo(
          image: 'assets/icons/ic_send_money.png',
          title: AppLocalizations.of(context)!.internalFundTransfer,
          description:
              AppLocalizations.of(context)!.internalFundTransferDescription),
      BankTransferOptionPojo(
          image: 'assets/icons/ic_favourites.png',
          title: AppLocalizations.of(context)!.favouriteAccount,
          description:
              AppLocalizations.of(context)!.favouriteAccountDescription),
    ];
  }

  @override
  Widget build(BuildContext context) {
    if (!isListInitialized) {
      initializeSendMoneyModelList(context);
      isListInitialized = true;
    }

    return SafeArea(
      child: Container(
        color: Palette.white,
        child: Stack(
          children: [
            CurvedToolBar(titleName: AppLocalizations.of(context)!.sendMoney),
            Positioned(
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                color: Palette.getBackgroundColorWithOpacity(),
                // color: Palette.red,
                child: Padding(
                  padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
                  child: mainView(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mainView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(padding),
            child: Column(
              children: [
                ListView.builder(
                    shrinkWrap: true,
                    itemCount: sendMoneyModelList.length,
                    itemBuilder: (BuildContext context, int index) {
                      BankTransferOptionPojo sendMoneyModel =
                          sendMoneyModelList[index];
                      return GestureDetector(
                        onTap: () {
                          _nextPageView(index, context);
                        },
                        child: SendMoneyListItem(
                            sendMoneyModel: sendMoneyModel),
                      );
                    }),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void _nextPageView(int index, BuildContext context) {
    Widget viewPage;
    switch (index) {
      case 0:
        viewPage = const InterBankTransfer();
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
