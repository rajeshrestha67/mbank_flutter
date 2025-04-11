part of 'revenuePayment_bloc.dart';


abstract class RevenuePaymentEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class FetchRevenuePaymentDetails extends RevenuePaymentEvent{

  final String voucherCode;
  final double amount;

  FetchRevenuePaymentDetails({
    required this.voucherCode,
    required this.amount,
  });

  @override
  List<Object?> get props => [];
}