part of 'transactionHistoryBloc.dart';

abstract class TransactionHistoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchTransactionHistoryDetailEvent extends TransactionHistoryEvent {
  final String mPin;
  final int page_no;
  final String from_date;
  final String to_date;

  FetchTransactionHistoryDetailEvent({required this.page_no, required this.from_date, required this.to_date, required this.mPin});

  @override
  List<Object?> get props => [];
}