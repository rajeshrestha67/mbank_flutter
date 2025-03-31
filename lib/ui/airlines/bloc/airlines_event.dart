import 'package:equatable/equatable.dart';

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
