import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/chequeRequest/ChequeRequestView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/LoanView.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/model/BankingDetailsPojo.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/ProfileDetailsView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/StatementView.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';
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
                      padding: const EdgeInsets.only(left: padding, top: 80, right: padding, bottom: 20),
                      child: Container(
                        padding: const EdgeInsets.only(left: padding, top: padding, right: padding, bottom: padding),
                        height: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(12)),
                          // color: Palette.white,
                          color: context.surfaceColor,
                        ),
                        child: bankingServiceList(),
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

  Widget bankingServiceList() {
    return FutureBuilder<List<BankingServiceDetails>>(
        future: SharedPreferenceManager.getBankingService(),
        builder: (context, snapshot) {
          final serviceDetailList = snapshot.data;
          if (serviceDetailList != null && serviceDetailList.isNotEmpty) {
            List<BankingDetailsPojo> details = [];
            details.add(BankingDetailsPojo(id: 1, image: 'assets/icons/ic_account_info.png', name: context.localizations.accountInfo));
            details.add(BankingDetailsPojo(id: 2, image: 'assets/icons/ic_statement.png', name: context.localizations.statement));

            for (var bankingService in serviceDetailList) {
              if (bankingService.uniqueIdentifier?.toLowerCase() == "fund_transfer" && bankingService.status?.toLowerCase() == "active") {
                details.add(BankingDetailsPojo(id: 4, image: 'assets/icons/ic_fund_transfer.png', name: context.localizations.fundTransfer));
              }
              if (bankingService.uniqueIdentifier?.toLowerCase() == "loan_payment" && bankingService.status?.toLowerCase() == "active") {
                details.add(BankingDetailsPojo(id: 3, image: 'assets/icons/ic_loan.png', name: context.localizations.loan));
              }
            }
            details.add(BankingDetailsPojo(id: 5, image: 'assets/icons/ic_cheque.png', name: context.localizations.chequeRequest));
            return bankingDetailGridView(details);
          }
          return const NoDataFoundView();
        });
  }

  Widget bankingDetailGridView(List<BankingDetailsPojo> details) {
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      children: List.generate(details.length, (index) {
        return GestureDetector(
          onTap: () {
            _goToPage(details[index], context);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: Palette.primaryColor.withOpacity(0.1),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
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
              ),
              const SizedBox(height: 4),
              Text(
                details[index].name,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: regularTextStyle(context.regularTextColor, false),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _goToPage(BankingDetailsPojo bankingPojo, BuildContext context) {
    Widget page;

    switch (bankingPojo.id) {
      case 1:
        page = ProfileDetailsView(titleName: AppLocalizations.of(context)!.accountInfo);
        break;
      case 2:
        page = const StatementInfoView();
        break;
      case 3:
        page = const LoanView();
        break;
      case 4:
        page = const FundTransferView();
        break;
      case 5:
        page = const ChequeRequestView();
        break;

      default:
        page = const BankView(); // default item when no matching category found
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return page;
    }));
  }
}
