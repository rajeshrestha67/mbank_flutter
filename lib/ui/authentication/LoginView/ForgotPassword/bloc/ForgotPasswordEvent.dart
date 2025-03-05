import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/model/ForgotPasswordPojo.dart';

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
