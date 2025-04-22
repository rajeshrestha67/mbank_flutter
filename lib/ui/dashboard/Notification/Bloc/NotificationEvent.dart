abstract class NotificationEvent {
  const NotificationEvent();
}

class FetechNotificationInbox extends NotificationEvent {}

class FetechNotificatonSeenStatus extends NotificationEvent {
  String timestamp;
  FetechNotificatonSeenStatus({required this.timestamp});
}

class FetechNotificationDetails extends NotificationEvent {}