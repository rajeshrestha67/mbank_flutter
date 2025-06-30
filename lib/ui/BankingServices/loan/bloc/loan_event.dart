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


class FetchLoanStatementEvent extends LoanEvent {
  final String selectedAccountNumber;
  final String fromDate;
  final String toDate;

  FetchLoanStatementEvent({
    required this.selectedAccountNumber,
    required this.fromDate,
    required this.toDate,
  });

  @override
  List<Object?> get props => [];
}