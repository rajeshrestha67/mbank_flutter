import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';

abstract class CoopContactState extends Equatable {
  const CoopContactState();
}

class CoopContactInitialState extends CoopContactState {
  @override
  List<Object?> get props => [];
}

class CoopContactLoadingState extends CoopContactState {
  @override
  List<Object?> get props => [];
}

class CoopContactFetchedState extends CoopContactState {
  final CoopActivitiesDetails coopActivitiesDetails;

  const CoopContactFetchedState({
    required this.coopActivitiesDetails,
  });

  @override
  List<Object?> get props => [];
}

class CoopContactFetchErrorState extends CoopContactState {
  final String message;

  const CoopContactFetchErrorState({
    required this.message,
  });

  @override
  List<Object?> get props => [];
}
