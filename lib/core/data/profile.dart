import 'package:flutter/material.dart';

// ── UserProfile model ─────────────────────────────────────────────────────────
// All fields are plain strings so this maps directly onto a Firestore
// document. When Firebase is connected, replace ProfileNotifier._save()
// with a Firestore write and optionally persist the image URL to Storage.

class UserProfile {
  final String fullName;
  final String username;
  final String email;
  final String phone;
  final String dateOfBirth;
  final String gender;
  final String address;
  final String city;
  final String postalCode;
  final String country;

  // imageBytes is UI-only — Firestore would store a download URL instead.
  final List<int>? imageBytes;

  // Fallback network URL used when no local image has been picked.
  // Replace with a Firestore user.photoUrl field when Firebase is wired up.
  final String? networkImageUrl;

  const UserProfile({
    required this.fullName,
    required this.username,
    required this.email,
    required this.phone,
    this.dateOfBirth = '',
    this.gender = '',
    this.address = '',
    this.city = '',
    this.postalCode = '',
    this.country = '',
    this.imageBytes,
    this.networkImageUrl,
  });

  UserProfile copyWith({
    String? fullName,
    String? username,
    String? email,
    String? phone,
    String? dateOfBirth,
    String? gender,
    String? address,
    String? city,
    String? postalCode,
    String? country,
    List<int>? imageBytes,
    bool clearImageBytes = false,
    String? networkImageUrl,
    bool clearNetworkImageUrl = false,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      imageBytes: clearImageBytes ? null : (imageBytes ?? this.imageBytes),
      networkImageUrl: clearNetworkImageUrl
          ? null
          : (networkImageUrl ?? this.networkImageUrl),
    );
  }
}

// ── Default sample profile ────────────────────────────────────────────────────
// Replace this with a Firestore fetch in initState when Firebase is connected.

final _defaultProfile = UserProfile(
  fullName: 'Sarah Johnson',
  username: 'sarah.j',
  email: 'sarah.johnson@email.com',
  phone: '+92 300 1234567',
  dateOfBirth: '15 Mar 1992',
  gender: 'Female',
  address: 'House 14-B, Street 7, F-8/3',
  city: 'Islamabad',
  postalCode: '44000',
  country: 'Pakistan',
  networkImageUrl:
      'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg'
      '?auto=compress&cs=tinysrgb&w=200',
);

// ── ProfileNotifier ───────────────────────────────────────────────────────────
// Plain ChangeNotifier — no packages required.
// Provided at the HomeScreen level so Profile and EditProfile share it.
//
// Firebase integration path:
//   1. In initState, call a Firestore service to load the user document.
//   2. In save(), call the Firestore service to write the updated document.
//   3. Upload the picked image to Firebase Storage; store the URL in the doc.

class ProfileNotifier extends ChangeNotifier {
  UserProfile _profile = _defaultProfile;

  UserProfile get profile => _profile;

  // Update in memory and notify listeners immediately so ProfileScreen
  // refreshes without any additional navigation.
  void save(UserProfile updated) {
    _profile = updated;
    notifyListeners();
  }

  void removeProfilePicture() {
    _profile = _profile.copyWith(
      clearImageBytes: true,
      clearNetworkImageUrl: true,
    );
    notifyListeners();
  }
}
