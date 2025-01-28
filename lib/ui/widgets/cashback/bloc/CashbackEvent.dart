import 'package:mbank_app_flutter/ui/widgets/cashback/CashbackPojo.dart';

abstract class CashbackEvent {
  const CashbackEvent();
}

class GetCashbackEvent extends CashbackEvent {
  final CashbackPojo cashbackPojo;

  GetCashbackEvent({required this.cashbackPojo});
}
