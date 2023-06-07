import 'package:equatable/equatable.dart';

abstract class AccountEvent extends Equatable{
  const AccountEvent();
}

class FetchAccount extends AccountEvent{
  @override
  List<Object?> get props => [];
}

class FetchCustomerDetails extends AccountEvent{
  @override
  List<Object?> get props => [];
}