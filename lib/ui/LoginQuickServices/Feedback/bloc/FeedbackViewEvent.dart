

abstract class FeedbackEvent {
  const FeedbackEvent();
}

class FeedBackRequest extends FeedbackEvent {

  final String email;
  final String message;

  FeedBackRequest({

    required this.email,
    required this.message,
  });
}
class FeedBackRequestContactUs extends FeedbackEvent {
  final String name;
  final String phoneNumber;
  final String email;
  final String message;

  FeedBackRequestContactUs({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.message,
  });
}