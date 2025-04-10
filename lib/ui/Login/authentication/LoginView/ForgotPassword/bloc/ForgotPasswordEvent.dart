import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/model/ForgotPasswordPojo.dart';

abstract class ForgotPasswordEvent {
  const ForgotPasswordEvent();
}

class ForgotPasswordOtpRequestEvent extends ForgotPasswordEvent {
  final ForgotPasswordPojo forgotPasswordPojo;

  const ForgotPasswordOtpRequestEvent(this.forgotPasswordPojo);

  @override
  List<Object?> get props => [forgotPasswordPojo];
}

class VerifyOtpRequestEvent extends ForgotPasswordEvent {
  final String mobileNumber;
  final String otp;

  const VerifyOtpRequestEvent(this.mobileNumber, this.otp);

  @override
  List<Object?> get props => [mobileNumber, otp];
}

class SetNewMPinRequestEvent extends ForgotPasswordEvent {
  final String mobileNumber;
  final String otp;
  final String mPin;

  const SetNewMPinRequestEvent(this.mobileNumber, this.otp, this.mPin);

  @override
  List<Object?> get props => [mobileNumber, otp, mPin];
}
