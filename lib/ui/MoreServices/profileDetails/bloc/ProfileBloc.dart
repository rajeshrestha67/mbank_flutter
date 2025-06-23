import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/ProfileImageResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/ProfileRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/bloc/ProfileEvent.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/bloc/ProfileState.dart';

class ProfileBloc extends Bloc<ProfileEvent, GlobalApiResponseState> {
  final ProfileRepository profileRepository;

  ProfileBloc({required this.profileRepository}) : super(const InitialState()) {
    on<UploadProfileImageEvent>(uploadProfileImage);
  }

  uploadProfileImage(UploadProfileImageEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<ProfileImageResponse> profileImageResponse = await profileRepository.imageUpload(event.image);
      profileImageResponse.when(success: (ProfileImageResponse profileImageResponse) async {
        emitter(ProfileApiSuccessState(data: profileImageResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
