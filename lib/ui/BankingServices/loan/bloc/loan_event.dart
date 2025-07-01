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

  const FetchLoanStatementEvent({
    required this.selectedAccountNumber,
    required this.fromDate,
    required this.toDate,
  });

  @override
  List<Object?> get props => [];
}

class FetchLoanScheduleEvent extends LoanEvent {
  final String selectedAccountNumber;

  const FetchLoanScheduleEvent({
    required this.selectedAccountNumber,
  });

  @override
  List<Object?> get props => [selectedAccountNumber];
}

class FetchScheduleLoanDetailEvent extends LoanEvent {
  final String accountNumber;

  const FetchScheduleLoanDetailEvent({
    required this.accountNumber,
  });

  @override
  List<Object?> get props => [accountNumber];
}
