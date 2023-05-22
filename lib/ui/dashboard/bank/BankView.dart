import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/accountInfo/AccountInfo.dart';
import 'package:mbank_app_flutter/ui/balanceInfo/BalanceInquiry.dart';
import 'package:mbank_app_flutter/ui/chequeRequest/ChequeRequestView.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/model/BankingDetails.dart';
import 'package:mbank_app_flutter/ui/fundTransfer/FundTransferView.dart';
import 'package:mbank_app_flutter/ui/loanInfo/LoanInfoView.dart';
import 'package:mbank_app_flutter/ui/requestRemit/RquestRemitView.dart';
import 'package:mbank_app_flutter/ui/statementInfo/StatementView.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../decoration/Styles.dart';
import '../widget/BankBannerView.dart';

List<BankingDetails> details = [
  BankingDetails(
      image: 'assets/icons/ic_account_info.png', name: 'Account Info...'),
  BankingDetails(image: 'assets/icons/ic_statement.png', name: 'Statement'),
  BankingDetails(image: 'assets/icons/ic_loan.png', name: 'Loan'),
  BankingDetails(image: 'assets/icons/ic_cheque.png', name: 'Cheque Request'),
  BankingDetails(
      image: 'assets/icons/ic_balance_inquiry.png', name: 'Balance Inquiry'),
  BankingDetails(
      image: 'assets/icons/ic_fund_transfer.png', name: 'Fund Transfer'),
  BankingDetails(image: 'assets/icons/ic_remit.png', name: 'Request Remit'),
];

class BankView extends StatefulWidget {
  const BankView({Key? key}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const BankBannerView(),
        Expanded(
            child: Stack(
          children: [
            Container(
              height: 80,
              decoration: getRoundEdgesBottom(),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: Dimens.padding,
                top: Dimens.padding,
                right: Dimens.padding,
                bottom: 65,
              ),
              child: Container(
                height: double.infinity,
                decoration: getCircularEdgeWhiteBg(),
                child: bankingDetailGridView(context),
              ),
            )
          ],
        )),
      ],
    );
  }
}

Widget bankingContainer(BuildContext context) {
  return Card(
    elevation: 10,
    margin: const EdgeInsets.only(left: 10.0, right: 10.0),
    child: Container(
      height: MediaQuery.of(context).size.height / 1.4,
      width: MediaQuery.of(context).size.width / 1,
      decoration: const BoxDecoration(
        color: Palette.white,
        borderRadius: BorderRadius.all(Radius.circular(12.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
            left: 15.0, right: 15.0, top: 10.0, bottom: 5.0),
        child: bankingDetailGridView(context),
      ),
    ),
  );
}

// details[index].name
Widget bankingDetailGridView(BuildContext context) {
  return GridView.count(
    crossAxisCount: 3,
    mainAxisSpacing: 20,
    crossAxisSpacing: 10,
    children: List.generate(details.length, (index) {
      return GestureDetector(
        onTap: () {
          _goToPage(index, context);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 10,
            ),
            Flexible(
              child: CircleAvatar(
                radius: 35,
                backgroundColor: Palette.primaryColor.withOpacity(0.1),
                child: Center(
                  child: Image.asset(details[index].image,
                      fit: BoxFit.cover,
                      width: 45,
                      height: 45,
                      color: Palette.primaryColor),
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              details[index].name,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Palette.textColor,
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      );
    }),
  );
}

void _goToPage(int length, BuildContext context) {
  Widget page;

  // You can also use if else here.
  switch (length) {
    case 0:
      page = const AccountInfoView();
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
      page = const BalanceInquiryView();
      break;
    case 5:
      page = const FundTransferView();
      break;
    case 6:
      page = const RequestRemitView();
      break;
    default:
      page = const BankView(); // default item when no matching category found
  }

  Navigator.push(context, MaterialPageRoute(builder: (context) {
    return page;
  }));
}
