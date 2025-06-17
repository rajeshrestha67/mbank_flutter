import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/chequeRequest/ChequeRequestView.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/model/BankingDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loanInfo/LoanInfoView.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/ProfileDetailsView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/StatementView.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../BankingServices/bankTransfer/fundTransfer/FundTransferView.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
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
          BankingDetails(image: 'assets/icons/ic_account_info.png', name: AppLocalizations.of(context)!.accountInfo),
          BankingDetails(image: 'assets/icons/ic_statement.png', name: AppLocalizations.of(context)!.statement),
          BankingDetails(image: 'assets/icons/ic_loan.png', name: AppLocalizations.of(context)!.loan),
          BankingDetails(image: 'assets/icons/ic_cheque.png', name: AppLocalizations.of(context)!.chequeRequest),
          BankingDetails(image: 'assets/icons/ic_fund_transfer.png', name: AppLocalizations.of(context)!.fundTransfer),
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
    return ScaffoldWrapper(
      body: SafeArea(
        child: Container(
          color: context.backgroundColor,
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
                        top: 80,
                        right: padding,
                        bottom: 20,
                      ),
                      child: Container(
                        padding: const EdgeInsets.only(
                          left: padding,
                          top: padding,
                          right: padding,
                          bottom: padding,
                        ),
                        height: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(12)),
                          // color: Palette.white,
                          color: context.surfaceColor,
                        ),
                        child: bankingDetailGridView(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget bankingDetailGridView(BuildContext context) {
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
                      color: context.iconColor,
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
                  color: context.regularTextColor,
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
        page = ProfileDetailsView(titleName: AppLocalizations.of(context)!.accountInfo);
        break;
      case 1:
        page = const StatementInfoView();
        break;
      case 2:
        page = const LoanInfoView();
        break;
      case 3:
        page = const ChequeRequestView();
        break;
      case 4:
        page = const FundTransferView();
        break;

      default:
        page = const BankView(); // default item when no matching category found
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return page;
    }));
  }
}
