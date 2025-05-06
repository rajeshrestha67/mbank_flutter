import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponseTransactionList.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

class RecentDetailView extends StatefulWidget {
  final TransactionHistoryResponseTransactionList transactionDetails;
  final Function(TransactionHistoryResponseTransactionList,{bool? isTicketStatus}) onSelectBoardingPDF;
  const RecentDetailView({super.key, required this.transactionDetails, required this.onSelectBoardingPDF});

  @override
  State<RecentDetailView> createState() => _RecentDetailViewState();
}

class _RecentDetailViewState extends State<RecentDetailView> {
  late AppLocalizations localizations;
  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      child: Container(
        color: Palette.white,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            topTitle(),
            SizedBox(height: extraSmallPadding),
            details(),
          ],
        ),
      ),
    );
  }
  Widget topTitle(){
    return Container(
      width: double.infinity,
      color: Palette.primaryColor,
      padding: EdgeInsets.all(smallPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.transactionDetails.service ?? "",
            style: semiMediumTextStyle(Palette.white, true)),
          SizedBox(height: extraSmallMargin),
      Text(widget.transactionDetails.date ?? "",
        style: smallTextStyle(Palette.white),),
        ],
      ),
    );
  }
  Widget details(){
    return SingleChildScrollView(
      child: Container(
        padding:  EdgeInsets.all(smallPadding),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Transaction Identifier",style: smallTextStyle(Palette.textColor)),
                SizedBox(width: smallPadding,),
                Text("Amount",textAlign : TextAlign.right,style: smallTextStyle(Palette.textColor)),
              ],
            ),
            SizedBox(height: extraSmallPadding,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.transactionDetails.transactionIdentifier ?? "",style: regularTextStyle(Palette.textColor,true)),
                SizedBox(width: smallPadding,),
                Text("${context.localizations.npr} ${widget.transactionDetails.amount.toString()}",textAlign : TextAlign.right,
                    style: regularTextStyle(Palette.textColor,true)),
              ],
            ),
            SizedBox(height: smallPadding,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Service",style: smallTextStyle(Palette.textColor)),
                SizedBox(width: smallPadding,),
                Text("Service To",textAlign : TextAlign.right,style: smallTextStyle(Palette.textColor)),
              ],
            ),
            SizedBox(height: extraSmallPadding,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(widget.transactionDetails.service ?? "",style: regularTextStyle(Palette.textColor,true))),
                SizedBox(width: smallPadding,),
                Expanded(child: Text(widget.transactionDetails.serviceTo ?? "",textAlign : TextAlign.right,style: regularTextStyle
                  (Palette
                    .textColor,true)
                )),
              ],
            ),
            SizedBox(height: smallPadding,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Status",style: smallTextStyle(Palette.textColor)),
              ],
            ),
            SizedBox(height: extraSmallPadding,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(widget.transactionDetails.status ?? "",style: regularTextStyle(Palette.textColor,true))),
                SizedBox(width: smallPadding,),
                GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                    widget.onSelectBoardingPDF(widget.transactionDetails, isTicketStatus: false);
                  },
                  child: Image.asset(
                    "assets/icons/ic_pdf.png",
                    height: 30,
                    width: 30,
                  ),
                ),
              ],
            ),
            SizedBox(height: padding,),
            (widget.transactionDetails.ticketStatus == true) ?
            GestureDetector(
              onTap: (){
                Navigator.pop(context);
                widget.onSelectBoardingPDF(widget.transactionDetails, isTicketStatus: widget.transactionDetails.ticketStatus);
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 140,
                  decoration: BoxDecoration(
                    // color: Palette.black,
                    border: Border.all(
                        color: Palette.black,
                        width: 1
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(extraSmallPadding),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/icons/ic_pdf.png",
                          height: 30,
                          width: 30,
                        ),
                        const Text(
                          Strings.downloadPdfTicket,
                          style:
                          TextStyle(fontWeight: FontWeight.w500, fontSize: smallTextSize),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ) : SizedBox.shrink(),
            SizedBox(height: padding,),
            cancelActionView()
          ],
        ),
      ),
    );
  }
  Widget cancelActionView() {
    return AppButton(
        text: localizations.done,
        buttonStyle: ButtonStyleEnum.filled,
        onPressed: () {
          Navigator.pop(context);
        });
  }
}
