import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FetchPdfResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FilePdfView.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerBloc.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerEvent.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerState.dart';
import 'package:mbank_app_flutter/ui/fileViewer/repository/FileViewerRepository.dart';

class FileViewer extends StatefulWidget {
  final String transactionId;
  final String? fileName;
  final String? uniqueIdentifier;
  final bool? isticketStatusEnabled;

  const FileViewer({
    Key? key,
    required this.transactionId,
    this.fileName,
    this.uniqueIdentifier,
    this.isticketStatusEnabled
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
    return Scaffold(
        body: SafeArea(
          child: MultiRepositoryProvider(
              providers: [
                RepositoryProvider<FileViewerRepository>(
                  create: (context) => FileViewerRepository(),
                )
              ],
              child: MultiBlocProvider(
                providers: [
                  BlocProvider<FileViewerBloc>(
                      create:(context) {
                        final bloc = FileViewerBloc(
                          fileViewerRepository: context.read<FileViewerRepository>(),
                        );
                        if (widget.isticketStatusEnabled == true){
                          bloc.add(PdfTicketFileFetchEvent(transactionId: widget.transactionId, uniqueIdentifier: widget
                              .uniqueIdentifier ?? ""));
                        }else{
                          bloc.add(FileFetchEvent(transactionId: widget.transactionId));
                        }
                        return bloc;
                      }
                  )
                ],
                child: pdfViewer(),
              )),
        ));
  }
  Widget pdfViewer() {
    return BlocListener<FileViewerBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: const ObjectKey("fetching pdf"));
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is FileViewerApiSuccessState<FetchPdfResponse>) {
            final detail = state.data?.detail;
            final url = detail?.url;
            if (url != null && url.isNotEmpty) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => FilePdfView(
                    url: url,
                    fileName: widget.fileName ?? "",
                  ),
                ),
              );
            } else {
              Navigator.pop(context);
            }
          }
          if (state is FileViewerPdfTicketApiSuccessState<DefaultResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null){
              final url = state.data?.detail_Url;
              if (url != null && url.isNotEmpty) {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => FilePdfView(
                          url: state.data?.detail_Url ?? "",
                          fileName: widget.fileName ?? "",
                        )));
              }else{
                Navigator.pop(context);
              }
            }

          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          Toastutils.showToast(state.exception?.message ?? "");
          Navigator.pop(context);
        } else {
          LoadingDialog.hide(context);
        }
      },
      child: const SizedBox.shrink(),
    );
  }
}
