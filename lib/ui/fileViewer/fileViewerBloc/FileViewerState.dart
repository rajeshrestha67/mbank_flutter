import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class FileViewerApiSuccessState<T> extends GlobalApiResponseState<T> {
  const FileViewerApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class FileViewerPdfTicketApiSuccessState<T> extends GlobalApiResponseState<T> {
  const FileViewerPdfTicketApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}