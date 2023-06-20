import 'package:equatable/equatable.dart';

abstract class TopUpEvent {
  const TopUpEvent();

}

class RequestTopUp extends TopUpEvent {

  final String services;
  final String amount;
  final String mobileNumber;
  RequestTopUp({required this.services,required this.amount,required this.mobileNumber});


}