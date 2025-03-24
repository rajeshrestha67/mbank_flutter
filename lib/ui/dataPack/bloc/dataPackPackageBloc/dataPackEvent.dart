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

class DataPackPayEvent extends DataPackEvent {
  final String serviceIdentifier;
  final String accountNumber;
  final String mobileNumber;
  final double amount;
  final String mPin;

  final String code;
  final String category;

  final DataPackHashResponse hashResponse;

  DataPackPayEvent({
    required this.serviceIdentifier,
    required this.accountNumber,
    required this.mobileNumber,
    required this.amount,
    required this.code,
    required this.category,
    required this.mPin,
    required this.hashResponse,
  });

  @override
  List<Object?> get props => [];
}
