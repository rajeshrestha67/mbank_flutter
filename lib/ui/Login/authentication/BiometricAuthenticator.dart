import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';


class BiometricAuthenticator {
  final String tag = "Biometric authenticator";
  String mPin = '';

  final LocalAuthentication _localAuth = LocalAuthentication();

  Function(String)? biometricAuthenticated;

  Future<void> authenticate([Function(String)? onAuthenticated]) async {
    bool authenticated = false;
    try {
      authenticated = await _localAuth.authenticate(
        localizedReason: 'Authenticate to Login',
        options: const AuthenticationOptions(
          useErrorDialogs: false,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      AppLog.e(tag, 'Error: $e');
    }

    if (authenticated) {
      mPin = await SharedPreferenceManager.getMpin();
      final callback = onAuthenticated ?? biometricAuthenticated;
      if (mPin.isNotEmpty && callback != null) {
        callback(mPin);
      }
    }
  }
}
