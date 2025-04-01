import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/pojo/FlightAvailabilityRequestPojo.dart';

abstract class AirlinesEvent extends Equatable {
  const AirlinesEvent();
}

class FetchAirlinesNationalityEvent extends AirlinesEvent {
  @override
  List<Object?> get props => [];
}

class FetchAirlinesLocationEvent extends AirlinesEvent {
  @override
  List<Object?> get props => [];
}

class FetchFlightAvailabilityEvent extends AirlinesEvent {
  FlightAvailabilityRequestPojo flightAvailabilityRequestPojo;

  FetchFlightAvailabilityEvent({required this.flightAvailabilityRequestPojo});

  @override
  List<Object?> get props => [];
}
