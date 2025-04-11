import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/ProfileImageResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/ProfileRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/bloc/ProfileEvent.dart';

class ProfileBloc extends Bloc<ProfileEvent,ApiResponseState>{
  final ProfileRepository profileRepository;

  ProfileBloc({required this.profileRepository})
      : super(ApiResponseState.loading("")) {
    on<ProfileImage>(setImage);

  }

  setImage(
      ProfileImage event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
    try {
      ApiResult<ProfileImageResponse> profileImageResponse =
      await profileRepository.imageUpload(event.image);
      profileImageResponse.when(
          success: (ProfileImageResponse profileImageResponse) async {
            emitter(ApiResponseState.completed(profileImageResponse));
          }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}