import 'package:local_auth/local_auth.dart';

final LocalAuthentication _localAuth = LocalAuthentication();
bool _isFingerprintAvailable = false;

Future<void> checkFingerprintAvailability() async {
  try {
    _isFingerprintAvailable = await _localAuth.canCheckBiometrics;
  } catch (e) {
    print(e);
  }
}

Future<void> authenticateFingerprint() async {
  try {
    bool authenticated = await _localAuth.authenticate(
      localizedReason: 'Authenticate for payment',
      useErrorDialogs: true,
      stickyAuth: true,
    );

    if (authenticated) {
      // Proceed with the payment
    }
  } catch (e) {
    print(e);
  }
}
