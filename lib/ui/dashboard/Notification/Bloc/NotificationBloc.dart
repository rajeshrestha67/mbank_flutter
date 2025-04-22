import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationState.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/Repository/NotificatioRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationInboxView/NotificationInboxResponse.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationView/NotificationViewResponse.dart';

class NotificationBloc extends Bloc<NotificationEvent,
    GlobalApiResponseState> {
  final NotificationRepository notificationRepository;

  NotificationBloc({required this.notificationRepository})
      : super(const InitialState()) {
    on<FetechNotificationDetails>(isNotificationNoticeTab);
    on<FetechNotificatonSeenStatus>(isNotificationSeen);
    on<FetechNotificationInbox>(getNotificationInbox);
  }

  isNotificationNoticeTab(NotificationEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetechNotificationDetails) {
      var param = {
        "pageNo": "1",
        "clientId": AppConstants.clientId
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<NotificationViewResponse> apiResult = await notificationRepository.isNotificationNoticeTab(param, null);
        apiResult.when(success: (NotificationViewResponse response) async {
          emitter(NotificationDetailsApiSuccessState<NotificationViewResponse>(
            data: response, message: '',));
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
  isNotificationSeen(NotificationEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetechNotificatonSeenStatus) {
      var param = {
        "timestamp": event.timestamp,
      };
      // emitter(const ApiLoadingState());
      try {
        ApiResult<DefaultResponse> apiResult = await notificationRepository.isNotificationSeen(param, null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(NotificaitonSeenStatusApiSuccessState<DefaultResponse>(
            data: response, message: '',));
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
  getNotificationInbox(NotificationEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetechNotificationInbox) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<NotificationInboxResponse> apiResult = await notificationRepository.getNotificationInbox(null, null);
        apiResult.when(success: (NotificationInboxResponse response) async {
          emitter(NotificationInboxApiSuccessState<NotificationInboxResponse>(
            data: response, message: '',));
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