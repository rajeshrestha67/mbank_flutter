import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';


abstract class BannerState extends Equatable {
  const BannerState();
}

class BannerInitialState extends BannerState {
  const BannerInitialState();

  @override
  List<Object?> get props => [];
}

class BannerLoadingState extends BannerState {
  const BannerLoadingState();

  @override
  List<Object?> get props => [];
}

class BannerFetchedState extends BannerState {
  final BannerResponse bannerResponse;

  const BannerFetchedState({
    required this.bannerResponse,
  });


  @override
  List<Object?> get props => [];
}
