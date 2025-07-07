import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/Utils.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FileViewer.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionDataItem.dart';

class TransactionSuccessView extends StatelessWidget {
  final Map<String, String> data;
  final String message;
  final String transactionId;
  final String? uniqueIdentifier;
  final bool? isPdfTicket;
  final String? fileName;

  const TransactionSuccessView(
      {Key? key,
      required this.data,
      required this.transactionId,
      required this.message,
      this.uniqueIdentifier,
      this.isPdfTicket, this.fileName})
      : super(key: key);

  Future<bool> disableBackButtonClick() async {
    return false;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Container(
            color: Palette.getBackgroundColorWithOpacity(),
            width: width,
            child: Column(
              children: [
                const SizedBox(height: 14),
                Text(
                  Strings.paymentSuccessful,
                  style: mediumTextStyle(Palette.textColor,true),
                ),
                Image.asset(
                  "assets/images/img_tran_success.png",
                  height: 120,
                  width: 120,
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(extraSmallMargin),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(padding),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            //message
                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: regularTextStyle(Palette.textColor, false),
                            ),
                            const SizedBox(height: halfMargin),
                            DottedDivider(),
                            const SizedBox(height: halfMargin),
                            //detail
                            Text(
                              Strings.transactionDetails,
                              style: semiMediumTextStyle(Palette.textColor,false),
                            ),
                            const SizedBox(height: halfMargin),
                            Flexible(
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: data.length,
                                itemBuilder: (BuildContext context, int index) {
                                  String key = data.keys.elementAt(index);
                                  return TransactionDataItem(
                                      title: key, detail: "${data[key]}");
                                },
                              ),
                            ),
                            const SizedBox(height: extraHalfMargin),
                            downloadPdfView(context)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: halfMargin),
                TextButton(
                  onPressed: () {
                    // Utils().goToDashboard(context);
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text('Go to Dashboard'),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  downloadPdfView(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return FileViewer(transactionId: transactionId,fileName: fileName,);
            }));
          },
          child: Row(
            children: [
              Image.asset(
                "assets/icons/ic_pdf.png",
                height: 30,
                width: 30,
              ),
              const Text(
                Strings.downloadPdf,
                style:
                    TextStyle(fontWeight: FontWeight.w500, fontSize: smallTextSize),
              ),
            ],
          ),
        ),
        SizedBox(width: halfPadding,),
        (isPdfTicket == true) ?
        GestureDetector(
          onTap: (){
            navigateToPage(context, FileViewer(transactionId: transactionId,uniqueIdentifier: uniqueIdentifier,
              isticketStatusEnabled: isPdfTicket,fileName: fileName,));
          },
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
        ) : SizedBox.shrink()
      ],
    );
  }
}

/*

Expanded(
child: Padding(
padding: const EdgeInsets.all(16.0),
child: ListView.builder(
itemCount: data.length,
itemBuilder: (BuildContext context, int index) {
String key = data.keys.elementAt(index);
return TransactionDataItem(
title: key, detail: "${data[key]}");
},
),
),
),*/
