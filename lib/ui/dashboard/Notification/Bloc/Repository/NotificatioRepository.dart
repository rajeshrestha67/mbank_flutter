import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationInboxView/NotificationInboxResponse.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationView/NotificationViewResponse.dart';

class NotificationRepository {
  NetworkService networkService = NetworkService();

  NotificationRepository();

  Future<ApiResult<NotificationViewResponse>> isNotificationNoticeTab(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getNotificationsDetails, queryParamsArgs, null);
      return ApiResult.success(data: NotificationViewResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> isNotificationSeen(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.getIsNotificationSeen, queryParamsArgs, null, null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<NotificationInboxResponse>> getNotificationInbox(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getNotificationInbox, null, null);
      return ApiResult.success(data: NotificationInboxResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}