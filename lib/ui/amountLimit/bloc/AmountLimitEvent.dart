

import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

abstract class AmountLimitEvent{
  const AmountLimitEvent();

}

class AmountLimitRequest extends AmountLimitEvent{
  final String profileTypes;
  final String accountNumber;

  AmountLimitRequest(this.profileTypes,this.accountNumber);
  @override
  List<Object?> get props=>[];
}