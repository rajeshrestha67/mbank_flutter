part of 'revenuePayment_bloc.dart';


abstract class RevenuePaymentEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class FetchRevenuePaymentDetails extends RevenuePaymentEvent{
  final String serviceIdentifier;
  final String voucherCode;
  final double amount;

  FetchRevenuePaymentDetails({
    required this.serviceIdentifier,
    required this.voucherCode,
    required this.amount,
  });

  @override
  List<Object?> get props => [];
}

class GovRevenuePaymentEvent extends RevenuePaymentEvent {
  final String serviceIdentifier;
  final String accountNumber;
  final String amount;
  final String mPin;
  final GovernmentRevenuePaymentPojo govRevenuePaymentPojo;

  GovRevenuePaymentEvent(
      {required this.serviceIdentifier,
      required this.accountNumber,
      required this.amount,
      required this.mPin,
      required this.govRevenuePaymentPojo});
}