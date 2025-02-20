import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/Utils.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FileViewer.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionDataItem.dart';

class TransactionSuccessView extends StatelessWidget {
  final Map<String, String> data;
  final String message;
  final String transactionId;

  const TransactionSuccessView(
      {Key? key,
      required this.data,
      required this.transactionId,
      required this.message})
      : super(key: key);

  Future<bool> disableBackButtonClick() async {
    return false;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: Container(
            color: Palette.getBackgroundColorWithOpacity(),
            width: width,
            child: Column(
              children: [
                const SizedBox(height: 32),
                const Text(
                  Strings.paymentSuccessful,
                  style: TextStyle(
                      color: Palette.textColor,
                      fontFamily: Strings.fontFamily,
                      fontWeight: FontWeight.w900,
                      fontSize: largeTextSize),
                ),
                Image.asset(
                  "assets/images/img_tran_success.png",
                  height: 150,
                  width: 150,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(margin),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(padding),
                        child: Column(
                          children: [
                            //message
                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: regularTextStyle(Palette.textColor, false),
                            ),
                            const SizedBox(height: margin),
                            Container(
                              height: 1,
                              width: MediaQuery.of(context).size.width,
                              color: Palette.liteGrey,
                            ),

                            const SizedBox(height: margin),

                            //detail

                            Text(
                              Strings.transactionDetails,
                              style: mediumHeadingStyle(Palette.textColor),
                            ),
                            const SizedBox(height: margin),
                            Expanded(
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
                            const SizedBox(height: margin),
                            downloadPdfView(context)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: margin),
                TextButton(
                  onPressed: () {
                    Utils().goToDashboard(context);
                  },
                  child: const Text('Go to Dashboard'),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  downloadPdfView(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return FileViewer(transactionId: transactionId);
        }));
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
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
          )
        ],
      ),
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
