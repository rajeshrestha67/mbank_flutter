import 'package:mbank_app_flutter/network/apiResponse/EventResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';

import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';

class EventRepository {
  NetworkService networkService = NetworkService();

  EventRepository();

  Future<ApiResult<EventResponse>> fetchEventsDetails() async {
    try {
      final response =
      await networkService.get(ApiConstants.getEvents, null, null);
      return ApiResult.success(data: EventResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
