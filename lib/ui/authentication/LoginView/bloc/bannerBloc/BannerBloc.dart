import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../network/repository/BankBannerRepository.dart';
import 'BannerEvent.dart';
import 'BannerState.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final BankBannerRepository bankBannerRepository;

  BannerBloc({required this.bankBannerRepository})
      : super(const BannerInitialState()) {
    on<BannerFetchEvent>(fetchBankBanner);
  }

  void fetchBankBanner(
    BannerFetchEvent bankBannerFetchEvent,
    Emitter<BannerState> emitter,
  ) async {
    emitter(const BannerLoadingState());
    final response = await bankBannerRepository.getBankBanner();
    emitter(BannerFetchedState(bannerResponse: response));
  }
}
