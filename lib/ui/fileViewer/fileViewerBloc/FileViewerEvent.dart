abstract class FileViewerEvent {}

class FileFetchEvent extends FileViewerEvent {
  final String transactionId;

  FileFetchEvent({required this.transactionId});
}
