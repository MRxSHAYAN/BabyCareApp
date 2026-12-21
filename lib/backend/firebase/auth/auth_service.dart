// lib/backend/firebase/auth/auth_service.dart
//
// Firebase Authentication service — stub only.
// No Firebase packages are installed yet.
// When you run `flutterfire configure` and add firebase_auth to pubspec.yaml,
// implement each method body using the Firebase SDK calls shown in the comments.
//
// Firestore user document schema (collection: users)
// ──────────────────────────────────────────────────
// Document ID : Firebase Auth UID  (e.g. "xK9mLp2QrT...")
//
// {
//   "uid"          : String   — matches the document ID
//   "fullName"     : String
//   "username"     : String
//   "email"        : String
//   "phone"        : String   — E.164 format e.g. "+923001234567"
//   "photoUrl"     : String?  — Firebase Storage download URL
//   "dateOfBirth"  : String?  — stored as "15 Mar 1992"
//   "gender"       : String?  — "Male" | "Female" | "Other" | "Prefer not to say"
//   "address"      : String?
//   "city"         : String?
//   "postalCode"   : String?
//   "country"      : String?
//   "createdAt"    : Timestamp
//   "updatedAt"    : Timestamp
// }

class AuthService {
  // Sign in with email and password.
  // Firebase: FirebaseAuth.instance.signInWithEmailAndPassword(email, password)
  Future<AuthResult> signIn(String email, String password) async {
    throw UnimplementedError('Connect Firebase Auth first.');
  }

  // Register a new user.
  // Firebase: FirebaseAuth.instance.createUserWithEmailAndPassword(email, password)
  //           then write the user document to Firestore via UserService.
  Future<AuthResult> register({
    required String fullName,
    required String phone,
    required String email,
    required String password,
  }) async {
    throw UnimplementedError('Connect Firebase Auth first.');
  }

  // Send a phone OTP for verification.
  // Firebase: FirebaseAuth.instance.verifyPhoneNumber(
  //             phoneNumber: phone,
  //             verificationCompleted: ...,
  //             verificationFailed: ...,
  //             codeSent: (verificationId, resendToken) { ... },
  //             codeAutoRetrievalTimeout: ...,
  //           )
  Future<void> sendPhoneOtp(String phoneNumber) async {
    throw UnimplementedError('Connect Firebase Auth first.');
  }

  // Verify the OTP the user typed in and return the credential.
  // Firebase: PhoneAuthProvider.credential(verificationId, smsCode)
  //           then FirebaseAuth.instance.signInWithCredential(credential)
  Future<AuthResult> verifyPhoneOtp(String verificationId, String smsCode) async {
    throw UnimplementedError('Connect Firebase Auth first.');
  }

  // Sign out the current user.
  // Firebase: FirebaseAuth.instance.signOut()
  Future<void> signOut() async {
    throw UnimplementedError('Connect Firebase Auth first.');
  }

  // Returns the currently signed-in user UID, or null if not signed in.
  // Firebase: FirebaseAuth.instance.currentUser?.uid
  String? get currentUserId => null;
}

// Result returned by sign-in and register calls.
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
