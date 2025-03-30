import 'package:equatable/equatable.dart';

abstract class CustomerDetailEvent extends Equatable {
  const CustomerDetailEvent();
}

class FetchCustomerDetailEvent extends CustomerDetailEvent {
  @override
  List<Object?> get props => [];
}

class FetchCustomerDetailFromDBEvent extends CustomerDetailEvent {
  @override
  List<Object?> get props => [];
}
