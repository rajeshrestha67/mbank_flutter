import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';

abstract class RecentTransactionEvent {
  const RecentTransactionEvent();
}

class FetchRecentTransaction extends RecentTransactionEvent {
  final RecentTransactionPojo recentTransactionPojo;

  FetchRecentTransaction({required this.recentTransactionPojo});
}