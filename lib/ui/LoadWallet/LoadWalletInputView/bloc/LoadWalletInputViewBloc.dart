import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/LoadWallet/LoadWalletInputView/Repository/LoadWalletInputViewRepository.dart';
import 'package:mbank_app_flutter/ui/LoadWallet/LoadWalletInputView/bloc/LoadWalletInputViewEvent.dart';
import 'package:mbank_app_flutter/ui/LoadWallet/LoadWalletInputView/bloc/LoadWalletInputViewState.dart';

class LoadWalletInputBloc extends Bloc<LoadWalletInputViewEvent,
    LoadWalletInputState> {
  final LoadWalletInputRepository loadWalletInputRepository;

  LoadWalletInputBloc({required this.loadWalletInputRepository})
      : super(InitialState()) {
    on<LoadWalletInputValidationRequest>(loadWalletValidation);
    on<LoadWalletInputPaymentRequest>(loadWalletPayment);
  }

  loadWalletValidation(LoadWalletInputViewEvent event,
      Emitter<LoadWalletInputState> emitter,) async {
    if (event is LoadWalletInputValidationRequest) {
      emitter(ApiLoadingState());

      var params = {
        'walletUsername': event.walletNumber,
        'walletId': event.walletId,
        'amount': event.amount,
      };

      try {
        ApiResult<DefaultResponse> defaultResponse =
        await loadWalletInputRepository.walletValidation(params, null);

        defaultResponse.when(
          success: (DefaultResponse response) async {
            emitter(ValidationApiSuccessState<DefaultResponse>(
              data: response,
              message: 'Validation successful.',
            ));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }

  loadWalletPayment(LoadWalletInputViewEvent event,
      Emitter<LoadWalletInputState> emitter,) async {
    if (event is LoadWalletInputPaymentRequest) {
      emitter(ApiLoadingState());

      var params = {
        'amount': event.amount,
        'account_number': event.accountNumber,
        'desc_one': event.walletNumber,
        'desc_two': event.remarks,
        'wallet_id': event.walletId,
        'validationIdentifier': event.validationIdentifier,
        'skipValidation': 'true',
      };

      try {
        ApiResult<DefaultResponse> defaultResponse =
        await loadWalletInputRepository.walletPayment(params, null);

        defaultResponse.when(
          success: (DefaultResponse response) async {
            print("Payment response: ${response}");
            emitter(PaymentApiSuccessState<DefaultResponse>(data: response, message: 'Payment successful.',));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}
