// Firebase Storage — profile pictures.
// Uncomment Firebase lines after `flutterfire configure`.
//
// Storage paths:
//   profiles/{uid}/avatar.jpg   — user profile photo
//   products/{productId}.jpg    — product images (public read)

// import 'dart:typed_data';
// import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  // final _storage = FirebaseStorage.instance;

  Future<String> uploadProfilePicture(String uid, List<int> imageBytes) async {
    // final ref = _storage.ref('profiles/$uid/avatar.jpg');
    // await ref.putData(
    //   Uint8List.fromList(imageBytes),
    //   SettableMetadata(contentType: 'image/jpeg'),
    // );
    // return await ref.getDownloadURL();
    throw UnimplementedError('Connect Firebase Storage first.');
  }

  Future<void> deleteProfilePicture(String uid) async {
    // try {
    //   await _storage.ref('profiles/$uid/avatar.jpg').delete();
    // } catch (_) {}
  }

  Future<String?> getProfilePictureUrl(String uid) async {
    // try {
    //   return await _storage.ref('profiles/$uid/avatar.jpg').getDownloadURL();
    // } catch (_) { return null; }
    return null;
  }
}
