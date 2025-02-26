import 'package:flutter/material.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class FundWebViewPage extends StatefulWidget {
  final Uri webUrl;

  const FundWebViewPage({super.key, required this.webUrl});

  @override
  _FundWebViewPageState createState() => _FundWebViewPageState();
}

class _FundWebViewPageState extends State<FundWebViewPage> {
  // InAppWebViewController? webViewController; // Nullable controller
  double progress = 0; // Track loading progress

  @override
  Widget build(BuildContext context) {
    print(widget.webUrl);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Load Fund'),
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.refresh),
      //       onPressed: () => webViewController?.reload(), // Reload page
      //     ),
      //   ],
      // ),
      // body: Column(
      //   children: [
      //     if (progress < 1.0) LinearProgressIndicator(value: progress), // Show loading bar
      //     Expanded(
      //       child: InAppWebView(
      //         initialUrlRequest: URLRequest(url: WebUri(widget.webUrl.toString())),
      //         onWebViewCreated: (controller) {
      //           webViewController = controller; // Assign controller
      //         },
      //         onProgressChanged: (controller, progressValue) {
      //           setState(() {
      //             progress = progressValue / 100; // Update progress
      //           });
      //         },
      //       ),
      //     ),
      //   ],
      // ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () async {
      //     final url = await webViewController?.getUrl(); // Get current URL
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(content: Text('Current URL: ${url?.toString() ?? "N/A"}')),
      //     );
      //   },
      //   child: const Icon(Icons.link),
      ),
    );
  }
}
