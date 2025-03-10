part of 'miniStatement_bloc.dart';

abstract class MiniStatementEvent extends Equatable{}

class FetchMiniStatement extends MiniStatementEvent{
  final String selectedAccountNumber;

  FetchMiniStatement({required this.selectedAccountNumber});

  @override
  List<Object?> get props => [];

}