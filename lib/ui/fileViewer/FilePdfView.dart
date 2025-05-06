import 'dart:io';

import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/Utils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class FilePdfView extends StatefulWidget {
  final String url;
  final String fileName;
  const FilePdfView({super.key, required this.url, required this.fileName});

  @override
  State<FilePdfView> createState() => _FilePdfViewState();
}

class _FilePdfViewState extends State<FilePdfView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(margin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  // Utils().goToDashboard(context);
                  // Navigator.of(context).pop();
                },
                child: const Image(
                  width: 30,
                  height: 30,
                  image: AssetImage("assets/icons/ic_close.png"),
                ),
              ),
              Expanded(
                child: Center(
                    child: widget.url != null
                        ? showPdf(widget.url)
                        : const Center(/*child: CircularProgressIndicator()*/)),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: GestureDetector(
                  onTap: (){
                    sharePdfFile(widget.url);
                  },
                  child: Image(
                    image: const AssetImage("assets/icons/ic_share.png"),
                    width: 30,
                    height: 30,
                    color: Palette.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
// To Display PDF
  Future<PDFDocument> loadPdf(String url) async {
    url = AppConstants.baseUrl + url;
    return await PDFDocument.fromURL(url);
  }

  Widget showPdf(String url) {
    return FutureBuilder<PDFDocument>(
        future: loadPdf(url),
        builder: (BuildContext context, AsyncSnapshot<PDFDocument> snapshot) {
          if (snapshot.hasData) {
            return PDFViewer(document: snapshot.data!);
          } else {
            return const Center(child: Text('No PDF found'));
          }
        });
  }
  // For Share
  Future<void> sharePdfFile(String url) async {
    try {
      File pdfFile = await downloadPdf(AppConstants.baseUrl + url);

      await Share.shareXFiles(
        [XFile(pdfFile.path)],
        // text: 'PDF',
      );

      if (await pdfFile.exists()) {
        await pdfFile.delete();
        // print("Temp PDF will be deleted after sharing the pdf");
      }

    } catch (e) {
      print("Error sharing pdf file: $e");
    }
  }
  Future<File> downloadPdf(String url) async {
    final response = await http.get(Uri.parse(url));
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/${widget.fileName}_file.pdf');
    await file.writeAsBytes(response.bodyBytes);
    return file;
  }
}
