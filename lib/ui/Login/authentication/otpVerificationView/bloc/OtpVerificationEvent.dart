abstract class OtpVerificationEvent {
  const OtpVerificationEvent();
}

class OtpVerificationEventRequest extends OtpVerificationEvent {
  final String username;
  final String password;
  final String otp;
  final String deviceId;

  OtpVerificationEventRequest({
    required this.username,
    required this.password,
    required this.otp,
    required this.deviceId
  });
}