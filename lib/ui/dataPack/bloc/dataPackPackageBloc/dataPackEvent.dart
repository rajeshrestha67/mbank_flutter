part of 'dataPackBloc.dart';

abstract class DataPackEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class DataPackPackageFetchEvent extends DataPackEvent {
  final String serviceIdentifier;

  DataPackPackageFetchEvent({required this.serviceIdentifier});

  @override
  List<Object?> get props => [];
}

class DataPackPayEvent extends DataPackEvent{
  final String? serviceIdentifier;
  final String? accountNumber;
  final String? mobileNumber;
  final double? amount;
  final String? mPin;

  final String? resultMessage;
  final String? code;
  final String? category;
  final String? status;

  DataPackPayEvent({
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
