// lib/backend/firebase/firestore/user_service.dart
//
// Firestore user profile service — stub only.
// No Firebase packages are installed yet.
//
// Firestore collection : users
// Document ID          : Firebase Auth UID
//
// Schema
// ──────
// Field         Type        Required   Notes
// uid           String      yes        same as document ID
// fullName      String      yes
// username      String      yes
// email         String      yes
// phone         String      yes        E.164 format
// photoUrl      String      no         Firebase Storage download URL
// dateOfBirth   String      no         e.g. "15 Mar 1992"
// gender        String      no         "Male" | "Female" | "Other" | "Prefer not to say"
// address       String      no
// city          String      no
// postalCode    String      no
// country       String      no
// createdAt     Timestamp   yes        set once on registration
// updatedAt     Timestamp   yes        set on every profile update

import 'package:babycare/core/data/profile.dart';

class UserService {
  // Load the user document from Firestore and return a UserProfile.
  // Firebase:
  //   final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
  //   return UserProfile(fullName: doc['fullName'], ...);
  Future<UserProfile?> getUser(String uid) async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Write or overwrite the user document in Firestore.
  // Firebase:
  //   await FirebaseFirestore.instance.collection('users').doc(uid).set({
  //     'fullName'  : profile.fullName,
  //     'username'  : profile.username,
  //     'email'     : profile.email,
  //     'phone'     : profile.phone,
  //     'photoUrl'  : profile.networkImageUrl,
  //     'updatedAt' : FieldValue.serverTimestamp(),
  //     ...
  //   }, SetOptions(merge: true));
  Future<void> saveUser(String uid, UserProfile profile) async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Delete the user document (called when the account is deleted).
  // Firebase:
  //   await FirebaseFirestore.instance.collection('users').doc(uid).delete();
  Future<void> deleteUser(String uid) async {
    throw UnimplementedError('Connect Firestore first.');
  }
}
