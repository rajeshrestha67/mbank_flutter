import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract class ProfileEvent {
  const ProfileEvent();
}

class UploadProfileImageEvent extends ProfileEvent {
  File image;

  UploadProfileImageEvent(this.image);

  @override
  List<Object?> get props => [];
}
