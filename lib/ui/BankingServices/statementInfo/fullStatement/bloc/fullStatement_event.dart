part of 'fullStatement_bloc.dart';

abstract class FullStatementEvent extends Equatable {}

class FetchFullStatement extends FullStatementEvent {
  final String selectedAccountNumber;
  final String fromDate;
  final String toDate;

  FetchFullStatement({
    required this.selectedAccountNumber,
    required this.fromDate,
    required this.toDate,
  });

  @override
  List<Object?> get props => [];
}
