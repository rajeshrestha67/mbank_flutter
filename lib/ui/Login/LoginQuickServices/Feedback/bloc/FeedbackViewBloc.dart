import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/Repository/FeedBackRepository.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/bloc/FeedbackApiState.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/bloc/FeedbackViewEvent.dart';

class FeedBackBloc extends Bloc<FeedbackEvent, GlobalApiResponseState> {
  final FeedBackRepository feedBackRepository;

  FeedBackBloc({required this.feedBackRepository})
      : super(const InitialState()) {
    on<FeedBackRequest>(feedBack);
    on<FeedBackRequestContactUs>(feedBackContactUs);
  }

  feedBack(FeedbackEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FeedBackRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'email': event.email,
        'message': event.message,
      };
      try {
        ApiResult<DefaultResponse> defaultResponse =
        await feedBackRepository.feedBack(params, null);
        defaultResponse.when(
          success: (DefaultResponse response) async {
            emitter(FeedbackApiState(data: response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  feedBackContactUs(FeedbackEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FeedBackRequestContactUs) {
      emitter(const ApiLoadingState());
      var params = {
        'email': event.email,
        'message': event.message,
        'name':event.name,
        'number':event.phoneNumber
      };
      try {
        ApiResult<DefaultResponse> defaultResponse =
        await feedBackRepository.feedBackContactUs(params, null);
        defaultResponse.when(
          success: (DefaultResponse response) async {
            emitter(FeedbackContactUsState(data:response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}