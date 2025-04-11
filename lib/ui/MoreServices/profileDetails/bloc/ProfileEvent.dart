


import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract class ProfileEvent{

  const ProfileEvent();
}

class ProfileImage extends ProfileEvent{
     File image;
     ProfileImage(this.image);


  @override
  List<Object?> get props => [];
}