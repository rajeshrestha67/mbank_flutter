import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerEvent.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/bankBannerBloc/BankBannerState.dart';

import '../../../../../network/repository/BankBannerRepository.dart';

class BankBannerBloc extends Bloc<BankBannerEvent, BankBannerState> {
  final BankBannerRepository bankBannerRepository;

  BankBannerBloc({required this.bankBannerRepository})
      : super(const BankBannerInitialState()) {
    on<BankBannerFetchEvent>(onBankBannerFetched);
  }

  void onBankBannerFetched(
    BankBannerFetchEvent bankBannerFetchEvent,
    Emitter<BankBannerState> emitter,
  ) async {
    emitter(const BankBannerLoadingState());
    final response = await bankBannerRepository.getBankBanner();
    emitter(BankBannerFetchedState(bannerResponse: response));
  }
}
