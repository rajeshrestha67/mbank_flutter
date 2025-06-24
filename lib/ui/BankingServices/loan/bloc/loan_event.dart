import 'package:equatable/equatable.dart';

abstract class LoanEvent extends Equatable {
  const LoanEvent();
}

class FetchLoanDetailEvent extends LoanEvent {
  final String accountNumber;

  const FetchLoanDetailEvent({required this.accountNumber});

  @override
  List<Object?> get props => [accountNumber];
}
