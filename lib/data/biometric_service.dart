import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

// Hardware feature 2: fingerprint / face / screen lock.
class BiometricService {
  final _auth = LocalAuthentication();

  /// true = the user proved who they are. false = cancelled or failed.
  Future<bool> confirm(String reason) async {
    try {
      if (!await _auth.isDeviceSupported()) return false;
      return await _auth.authenticate(localizedReason: reason);
    } on MissingPluginException {
      return true; // browser: no biometrics, do not block the demo
    } catch (_) {
      return false; // cancelled or not recognised is a normal answer
    }
  }
}
