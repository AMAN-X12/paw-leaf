import 'package:firebase_auth/firebase_auth.dart';

// All Firebase Auth calls are in this one small class.
class AuthService {
  static FirebaseAuth get _auth => FirebaseAuth.instance;

  static User? get user => _auth.currentUser;
  static String get email => _auth.currentUser?.email ?? '';

  static Future<void> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  static Future<void> signUp(String email, String password) =>
      _auth.createUserWithEmailAndPassword(email: email, password: password);

  static Future<void> resetPassword(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  static Future<void> signOut() => _auth.signOut();

  static Future<void> deleteAccount() async => _auth.currentUser?.delete();

  // Turns Firebase error codes into plain messages for the user.
  static String message(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'That email address is not valid';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Wrong email or password';
      case 'email-already-in-use':
        return 'An account with this email already exists';
      case 'weak-password':
        return 'Password must be at least 6 characters';
      case 'network-request-failed':
        return 'No internet connection';
      case 'requires-recent-login':
        return 'Please sign in again, then retry';
      default:
        return e.message ?? 'Something went wrong';
    }
  }
}
