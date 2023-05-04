import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/network/networkExtension/ApiRequestStatus.dart';
import 'package:mbank_app_flutter/network/repository/BankBannerRepository.dart';

abstract class BankBannerState extends Equatable {
  const BankBannerState();
}

class BankBannerInitialState extends BankBannerState {
  const BankBannerInitialState();

  @override
  List<Object?> get props => [];
}

class BankBannerLoadingState extends BankBannerState {
  const BankBannerLoadingState();

  @override
  List<Object?> get props => [];
}

class BankBannerFetchedState extends BankBannerState {
  final BannerResponse bannerResponse;

  const BankBannerFetchedState({
    required this.bannerResponse,
  });


  @override
  List<Object?> get props => [];
}
