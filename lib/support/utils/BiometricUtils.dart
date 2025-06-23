import 'package:local_auth/local_auth.dart';
class BiometricUtils{
 /* void getAvailableBiometrics(){
    List<BiometricType> availableBiometrics = await auth.getAvailableBiometrics();

    if (Platform.isIOS) {
      if (availableBiometrics.contains(BiometricType.face)) {
        // Face ID.
      } else if (availableBiometrics.contains(BiometricType.fingerprint)) {
        // Touch ID.
      }
    }
  }*/
}
 //BiometricHelper
extension BiometricAuthExtension on LocalAuthentication {
  /// Checks if face authentication is available (Face ID or Android Face Unlock)
  Future<bool> isFaceAvailable() async {
    final biometrics = await getAvailableBiometrics();
    return biometrics.contains(BiometricType.face);
  }
  /// Checks if fingerprint authentication is available
  Future<bool> isFingerprintAvailable() async {
    final biometrics = await getAvailableBiometrics();
    return biometrics.contains(BiometricType.fingerprint);
  }

  Future<String> getBiometricTag() async {
    final biometrics = await getAvailableBiometrics();
    if (biometrics.contains(BiometricType.face)) {
      return 'face';
    } else if (biometrics.contains(BiometricType.fingerprint)) {
      return 'fingerprint';
    }
    return 'none';
  }
}