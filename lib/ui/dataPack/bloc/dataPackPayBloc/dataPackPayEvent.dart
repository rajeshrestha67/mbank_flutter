part of 'dataPackPayBloc.dart';

abstract class DataPackPayEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class FetchDataPackPayDetails extends DataPackPayEvent{
  final String? serviceIdentifier;
  final String? accountNumber;
  final String? mobileNumber;
  final double? amount;
  final String? mPin;

  final String? resultMessage;
  final String? code;
  final String? category;
  final String? status;

  FetchDataPackPayDetails({
    this.serviceIdentifier,
    this.accountNumber,
    this.mobileNumber,
    this.amount,
    this.mPin,

    this.resultMessage,
    this.code,
    this.category,
    this.status,
  });

  @override
  List<Object?> get props => [];
}