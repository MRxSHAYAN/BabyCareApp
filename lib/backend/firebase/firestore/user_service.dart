// Firestore users collection.
// Uncomment Firebase lines after `flutterfire configure`.

// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:babycare/core/data/profile.dart';

class UserService {
  // final _col = FirebaseFirestore.instance.collection('users');

  Future<UserProfile?> getUser(String uid) async {
    // final doc = await _col.doc(uid).get();
    // if (!doc.exists) return null;
    // final d = doc.data()!;
    // return UserProfile(
    //   fullName: d['fullName'] ?? '', username: d['username'] ?? '',
    //   email: d['email'] ?? '',       phone: d['phone'] ?? '',
    //   dateOfBirth: d['dateOfBirth'] ?? '', gender: d['gender'] ?? '',
    //   address: d['address'] ?? '',   city: d['city'] ?? '',
    //   postalCode: d['postalCode'] ?? '', country: d['country'] ?? '',
    //   networkImageUrl: d['photoUrl'],
    // );
    return null;
  }

  Future<void> saveUser(String uid, UserProfile p) async {
    // await _col.doc(uid).set({
    //   'uid': uid, 'fullName': p.fullName, 'username': p.username,
    //   'email': p.email, 'phone': p.phone,
    //   'dateOfBirth': p.dateOfBirth, 'gender': p.gender,
    //   'address': p.address, 'city': p.city,
    //   'postalCode': p.postalCode, 'country': p.country,
    //   'photoUrl': p.networkImageUrl,
    //   'updatedAt': FieldValue.serverTimestamp(),
    //   'createdAt': FieldValue.serverTimestamp(),
    // }, SetOptions(merge: true));
  }

  Future<void> deleteUser(String uid) async {
    // await _col.doc(uid).delete();
  }

  // Stream<UserProfile?> watchUser(String uid) => _col.doc(uid).snapshots().map((doc) {
  //   if (!doc.exists) return null;
  //   final d = doc.data()!;
  //   return UserProfile(
  //     fullName: d['fullName'] ?? '', username: d['username'] ?? '',
  //     email: d['email'] ?? '',       phone: d['phone'] ?? '',
  //     networkImageUrl: d['photoUrl'],
  //   );
  // });
}
