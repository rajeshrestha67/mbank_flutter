import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/balanceInfo/BalanceInquiry.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/SendMoneyView.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/model/BankingDetails.dart';
import 'package:mbank_app_flutter/ui/loanInfo/LoanInfoView.dart';
import 'package:mbank_app_flutter/ui/profileDetails/ProfileDetailsView.dart';
import 'package:mbank_app_flutter/ui/statementInfo/StatementView.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../bankTransfer/fundTransfer/FundTransferView.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../../decoration/Styles.dart';
import '../../qrScan/QrScannerView.dart';
import '../widget/BankBannerView.dart';

class BankView extends StatefulWidget {
  const BankView({Key? key}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  late List<BankingDetails> details = [];

  void initializeBankingDetails() {
    // Ensure that context is available before accessing AppLocalizations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        details = [
          BankingDetails(
              image: 'assets/icons/ic_account_info.png',
              name: AppLocalizations.of(context)!.accountInfo),
          BankingDetails(
              image: 'assets/icons/ic_statement.png',
              name: AppLocalizations.of(context)!.statement),
          BankingDetails(
              image: 'assets/icons/ic_loan.png',
              name: AppLocalizations.of(context)!.loan),
          BankingDetails(
              image: 'assets/icons/ic_cheque.png',
              name: AppLocalizations.of(context)!.chequeRequest),
          BankingDetails(
              image: 'assets/icons/ic_balance_inquiry.png',
              name: AppLocalizations.of(context)!.balanceInquiry),
          BankingDetails(
              image: 'assets/icons/ic_fund_transfer.png',
              name: AppLocalizations.of(context)!.fundTransfer),
          BankingDetails(
              image: 'assets/icons/ic_remit.png',
              name: AppLocalizations.of(context)!.requestRemit),
        ];
      });
    });
  }

  @override
  void initState() {
    super.initState();
    // Initialize details in a function to avoid issues with context
    initializeBankingDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          Expanded(
            flex: 4,
            child: Stack(
              children: [
                SizedBox(
                  height: 300,
                  child: ClipPath(
                    clipper: BottomCircularClipper(),
                    child: CustomPaint(
                      painter: AbstractBackgroundPainter(),
                      child: const Column(
                        children: [
                          BankBannerView(),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: padding,
                    top: 100,
                    right: padding,
                    bottom: 65,
                  ),
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: padding,
                      top: padding,
                      right: padding,
                      bottom: 65,
                    ),
                    height: double.infinity,
                    decoration: getCircularEdgeWhiteBg(context),
                    child: bankingDetailGridView(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget bankingDetailGridView(BuildContext context) {
    // Check if details is initialized before building the GridView
    if (details == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      children: List.generate(details.length, (index) {
        return GestureDetector(
          onTap: () {
            _goToPage(index, context);
          },

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Flexible(
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: Palette.primaryColor.withOpacity(0.1),
                  child: Center(
                    child: Image.asset(
                      details[index].image,
                      fit: BoxFit.cover,
                      width: 35,
                      height: 35,
                      // color: Palette.primaryColor,
                      color: Theme.of(context).iconTheme.color,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              Text(
                details[index].name,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: TextStyle(
                  // color: Palette.textColor,
                  color: Theme.of(context).textTheme.bodySmall!.color,
                  fontSize: smallTextSize,
                  fontFamily: Strings.fontFamily,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _goToPage(int index, BuildContext context) {
    Widget page;

    switch (index) {
      case 0:
        page = ProfileDetailsView(
            titleName: AppLocalizations.of(context)!.accountInfo);
        break;
      case 1:
        page = const StatementInfoView();
        break;
      case 2:
        page = const LoanInfoView();
        break;
      case 3:
        page = const QrScannerView();
        break;
      case 4:
        page = const BalanceInquiryView();
        break;
      case 5:
        page = const FundTransferView();
        break;
      case 6:
        page = const SendMoneyView();
        break;
      default:
        page = const BankView(); // default item when no matching category found
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return page;
    }));
  }
}
