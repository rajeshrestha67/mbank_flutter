import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
}

class FetchUserDetail extends HomeEvent {
  @override
  List<Object?> get props => [];
}
