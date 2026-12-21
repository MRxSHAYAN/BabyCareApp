// lib/backend/firebase/storage/storage_service.dart
//
// Firebase Storage service — stub only.
// No Firebase packages are installed yet.
//
// Storage folder structure
// ────────────────────────
// profiles/
//   {uid}/
//     avatar.jpg    — user profile picture (overwritten on each update)
//
// products/
//   {productId}.jpg — product images (uploaded once per product)
//
// File size limit  : 5 MB per profile picture
// Allowed formats  : jpg, jpeg, png, webp
// Access rules     : authenticated users can read/write their own profile folder;
//                    product images are public read

class StorageService {
  // Upload a profile picture from bytes and return the download URL.
  // Firebase:
  //   final ref = FirebaseStorage.instance.ref('profiles/$uid/avatar.jpg');
  //   await ref.putData(imageBytes, SettableMetadata(contentType: 'image/jpeg'));
  //   return await ref.getDownloadURL();
  Future<String> uploadProfilePicture(String uid, List<int> imageBytes) async {
    throw UnimplementedError('Connect Firebase Storage first.');
  }

  // Delete the profile picture for the given user.
  // Firebase:
  //   await FirebaseStorage.instance.ref('profiles/$uid/avatar.jpg').delete();
  Future<void> deleteProfilePicture(String uid) async {
    throw UnimplementedError('Connect Firebase Storage first.');
  }

  // Return the download URL for a user's profile picture.
  // Firebase:
  //   return await FirebaseStorage.instance.ref('profiles/$uid/avatar.jpg').getDownloadURL();
  Future<String?> getProfilePictureUrl(String uid) async {
    throw UnimplementedError('Connect Firebase Storage first.');
  }
}
