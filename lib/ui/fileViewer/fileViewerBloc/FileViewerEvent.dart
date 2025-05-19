abstract class FileViewerEvent {
  const FileViewerEvent();
}

class FileFetchEvent extends FileViewerEvent {
  final String transactionId;

  FileFetchEvent({required this.transactionId});
}
class PdfTicketFileFetchEvent extends FileViewerEvent {
  final String transactionId;
  final String uniqueIdentifier;

  PdfTicketFileFetchEvent({required this.transactionId, required this.uniqueIdentifier});
}
