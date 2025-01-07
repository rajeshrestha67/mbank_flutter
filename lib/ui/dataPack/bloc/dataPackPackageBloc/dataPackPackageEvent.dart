part of 'dataPackPackageBloc.dart';

abstract class DataPackPackageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchDataPackPackage extends DataPackPackageEvent {
  final String serviceIdentifier;

  FetchDataPackPackage({required this.serviceIdentifier});

  @override
  List<Object?> get props => [];
}
