import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/ChooseNLoadOptionView/ChooseNLoadOptionModel.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

class FundWebViewPage extends StatefulWidget {
  final Uri webUrl;
  final ChooseNLoadOptionModelPojo loadFundOptionDetails;
  const FundWebViewPage({super.key, required this.webUrl, required this.loadFundOptionDetails});

  @override
  _FundWebViewPageState createState() => _FundWebViewPageState();
}

class _FundWebViewPageState extends State<FundWebViewPage> {
  InAppWebViewController? webViewController; // Nullable controller
  double progress = 0; // Track loading progress

  @override
  Widget build(BuildContext context) {
    print(widget.webUrl);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Show loading bar if progress is less than 100%
            if (progress < 1.0)
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            // Stack for CurvedToolBar and WebView
            Expanded(
              child: Stack(
                children: [
                  // CurvedToolBar at the top
                  CurvedToolBar(titleName: widget.loadFundOptionDetails.name),

                  // WebView inside a Card
                  Padding(
                    padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
                    child: Padding(
                      padding: const EdgeInsets.all(halfPadding),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(cardRadius),
                        ),
                        elevation: 4, // Add shadow
                        child: Padding(
                          padding: const EdgeInsets.all(padding),
                          child: Container(
                            color: Palette.white,
                            child: InAppWebView(
                              initialUrlRequest: URLRequest(url: WebUri(widget.webUrl.toString())),
                              onWebViewCreated: (controller) {
                                webViewController = controller; // Assign controller
                              },
                              onLoadStart: (controller, url) async {
                              // Handle different URL conditions here;
                              if (url?.toString().contains("exitme/failure") == true) {
                                Navigator.pop(context);
                              }

                              if (url?.toString().contains("exitme/ambitious") == true) {
                                Navigator.pop(context);
                              }

                              if (url?.toString().contains("exitme/success") == true) {
                                _showSuccessAlert();
                              }
                            },
                              onLoadStop: (controller, url) {
                                // You can perform further actions when the page finishes loading
                                print("Finished loading: ${url?.toString()}");
                              },
                              onProgressChanged: (controller, progressValue) {
                                setState(() {
                                  progress = progressValue / 100; // Update progress
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  void _showSuccessAlert() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Success"),
          content: Text(
            "Your payment is successful. Please navigate to recent transactions for transaction report.\n Thank you.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.popUntil(context, (route) => route.isFirst); // Go to root view
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
