abstract class ShareEvent {
  const ShareEvent();
}

class FetchShareDetailEvent extends ShareEvent {
  final String accountNumber;

  FetchShareDetailEvent({
    required this.accountNumber,
  });
}
