// Firebase Auth — connect by running `flutterfire configure` then
// adding firebase_auth + firebase_core to pubspec.yaml.

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:babycare/backend/firebase/firestore/user_service.dart';
// import 'package:babycare/core/data/profile.dart';

class AuthService {
  // final _auth = FirebaseAuth.instance;

  Future<AuthResult> signIn(String email, String password) async {
    // try {
    //   final c = await _auth.signInWithEmailAndPassword(
    //       email: email.trim(), password: password);
    //   return AuthResult.ok(c.user!.uid);
    // } on FirebaseAuthException catch (e) {
    //   return AuthResult.error(_msg(e.code));
    // }
    return AuthResult.ok('stub-uid');
  }

  Future<AuthResult> register({
    required String fullName,
    required String phone,
    required String email,
    required String password,
  }) async {
    // try {
    //   final c = await _auth.createUserWithEmailAndPassword(
    //       email: email.trim(), password: password);
    //   await UserService().saveUser(c.user!.uid, UserProfile(
    //     fullName: fullName, username: email.split('@').first,
    //     email: email, phone: phone,
    //   ));
    //   return AuthResult.ok(c.user!.uid);
    // } on FirebaseAuthException catch (e) {
    //   return AuthResult.error(_msg(e.code));
    // }
    return AuthResult.ok('stub-uid');
  }

  Future<void> sendPhoneOtp({
    required String phoneNumber,
    required void Function(String vId) onCodeSent,
    required void Function(String error) onError,
  }) async {
    // await _auth.verifyPhoneNumber(
    //   phoneNumber: phoneNumber,
    //   verificationCompleted: (c) => _auth.signInWithCredential(c),
    //   verificationFailed: (e) => onError(_msg(e.code)),
    //   codeSent: (vId, _) => onCodeSent(vId),
    //   codeAutoRetrievalTimeout: (_) {},
    // );
    onCodeSent('stub-vId');
  }

  Future<AuthResult> verifyPhoneOtp(String vId, String smsCode) async {
    // try {
    //   final c = PhoneAuthProvider.credential(
    //       verificationId: vId, smsCode: smsCode);
    //   final r = await _auth.signInWithCredential(c);
    //   return AuthResult.ok(r.user!.uid);
    // } on FirebaseAuthException catch (e) {
    //   return AuthResult.error(_msg(e.code));
    // }
    return AuthResult.ok('stub-uid');
  }

  Future<void> signOut() async {
    // await _auth.signOut();
  }

  String? get currentUserId => null;
  // String? get currentUserId => _auth.currentUser?.uid;

  // Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ignore: unused_element
  String _msg(String code) {
    switch (code) {
      case 'user-not-found':            return 'No account found with this email.';
      case 'wrong-password':            return 'Incorrect password.';
      case 'email-already-in-use':      return 'This email is already registered.';
      case 'weak-password':             return 'Password must be at least 6 characters.';
      case 'invalid-email':             return 'Enter a valid email address.';
      case 'too-many-requests':         return 'Too many attempts. Try again later.';
      case 'invalid-verification-code': return 'The OTP you entered is incorrect.';
      default:                          return 'Something went wrong. Try again.';
    }
  }
}

class AuthResult {
  final bool success;
  final String? uid;
  final String? errorMessage;

  const AuthResult.ok(this.uid)
      : success = true,
        errorMessage = null;

  const AuthResult.error(this.errorMessage)
      : success = false,
        uid = null;
}
