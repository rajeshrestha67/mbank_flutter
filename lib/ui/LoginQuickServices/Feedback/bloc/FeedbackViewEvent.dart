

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