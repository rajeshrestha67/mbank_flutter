import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/Repository/FeedBackRepository.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/bloc/FeedbackViewEvent.dart';

class FeedBackBloc extends Bloc<FeedbackEvent, ApiResponseState> {
  final FeedBackRepository feedBackRepository;

  FeedBackBloc({required this.feedBackRepository})
      : super(ApiResponseState.loading('')) {
    on<FeedBackRequest>(feedBack);
    on<FeedBackRequestContactUs>(feedBackContactUs);
  }

  feedBack(FeedbackEvent event, Emitter<ApiResponseState> emitter) async {
    if (event is FeedBackRequest) {
      emitter(ApiResponseState.loading("loading..."));
      var params = {
        'email': event.email,
        'message': event.message,
      };
      try {
        ApiResult<DefaultResponse> defaultResponse =
        await feedBackRepository.feedBack(params, null);
        defaultResponse.when(
          success: (DefaultResponse response) async {
            emitter(ApiResponseState.completed(response));
          },
          failure: (AppException ex) async {
            emitter(ApiResponseState.error(ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiResponseState.error(e));
      }
    }
  }
  feedBackContactUs(FeedbackEvent event, Emitter<ApiResponseState> emitter) async {
    if (event is FeedBackRequestContactUs) {
      emitter(ApiResponseState.loading("loading..."));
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
            emitter(ApiResponseState.completed(response));
          },
          failure: (AppException ex) async {
            emitter(ApiResponseState.error(ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiResponseState.error(e));
      }
    }
  }
}