import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/FetchPdfResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerBloc.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerEvent.dart';
import 'package:mbank_app_flutter/ui/fileViewer/repository/FileViewerRepository.dart';

class FileViewer extends StatefulWidget {
  final String transactionId;

  const FileViewer({
    Key? key,
    required this.transactionId,
  }) : super(key: key);

  @override
  State<FileViewer> createState() => _FileViewerState();
}

class _FileViewerState extends State<FileViewer> {
  String? pdfUrl;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<FileViewerRepository>(
              create: (context) => FileViewerRepository(),
            )
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<FileViewerBloc>(
                create: (context) => FileViewerBloc(
                  fileViewerRepository: context.read<FileViewerRepository>(),
                )..add(FileFetchEvent(transactionId: widget.transactionId)),
              )
            ],
            child: pdfViewer(),
          )),
    ));
  }

  Widget pdfViewer() {
    return BlocListener<FileViewerBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
          LoadingDialog.show(context, key: const ObjectKey("fetching pdf"));
        } else if (state.status == Status.completed) {
          LoadingDialog.hide(context);
          FetchPdfResponse pdfResponse = state.data;
          setState(() {
            if (pdfResponse.detail != null &&
                pdfResponse.detail!.url != null &&
                pdfResponse.detail!.url!.isNotEmpty) {
              pdfUrl = pdfResponse.detail!.url!;
            }
          });
        } else if (state.status == Status.error) {
          LoadingDialog.hide(context);
          Toastutils.showToast("Something went wrong");
        } else {
          LoadingDialog.hide(context);
          Toastutils.showToast("Something went wrong 1");
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(margin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: (){
                Navigator.of(context).pop();
              },
              child: const Image(
                width: 30,
                height: 30,
                image: AssetImage("assets/icons/ic_close.png"),
              ),
            ),
            Expanded(
              child: Center(
                  child: pdfUrl != null
                      ? showPdf(pdfUrl!)
                      : const Center(child: CircularProgressIndicator())),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Image(
                image: const AssetImage("assets/icons/ic_share.png"),
                width: 30,
                height: 30,
                color: Palette.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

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
}
