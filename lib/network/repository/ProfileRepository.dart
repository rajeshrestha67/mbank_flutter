
import 'dart:io';

import 'package:image_picker/image_picker.dart';

import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../apiResponse/ProfileImageResponse.dart';
import '../base/ApiResult.dart';
import '../base/NetworkService.dart';

class ProfileRepository{

  NetworkService networkService = NetworkService();

  ProfileRepository();
  Future<ApiResult<ProfileImageResponse>> imageUpload(File image) async {
    try {
      final response =
      await networkService.postMultiPart(ApiConstants.profileImageUpload,image);
      return ApiResult.success(data: ProfileImageResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}