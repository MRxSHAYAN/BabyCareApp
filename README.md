# TheBabyHub

A Flutter e-commerce app for baby and infant products — built as an Aptech eProject.

---

## What the app does

TheBabyHub lets parents and caregivers browse baby products by category, view full product details, manage a wishlist and cart, track orders through a 7-stage timeline, search and filter products, and manage their profile including payment methods and support. The app is UI-complete with realistic dummy data and a live DummyJSON API fallback.

---

## Screens

| Screen | File | Notes |
|---|---|---|
| Splash | `features/splash/splash_screen.dart` | Animated logo, auto-navigates to Auth after 2.2 s |
| Auth — Sign In | `features/auth/auth_screen.dart` | Email + password, Google button (UI only) |
| Auth — Register | `features/auth/auth_screen.dart` | Two-step flow: details → phone OTP verification |
| Home | `features/home/screen/home_screen.dart` | Greeting, search, quick-tag chips, categories, carousel, grids |
| Categories | `features/categories/categories_screen.dart` | Filter chips, product rows, add-to-cart + wishlist wired to AppState |
| Product Detail | `features/product/product_detail_screen.dart` | Hero image, size/variant chips, qty, add to cart |
| Cart | `features/cart/cart_screen.dart` | Item list, qty controls, order summary, checkout |
| Orders | `features/orders/orders_screen.dart` | Order history with status badges |
| Track Order | `features/orders/track_order_screen.dart` | 7-stage timeline, parcel info, order actions |
| Order Details | `features/orders/order_detail_screen.dart` | Items, price summary, shipping, payment |
| Wishlist | `features/wishlist/wishlist_screen.dart` | Saved items, animated add-to-cart toggle, pre-loaded 4 items |
| Search | `features/search/search_screen.dart` | Full-text search, sale filter matches discounted products |
| Notifications | `features/notifications/notifications_screen.dart` | Mark-as-read per card and mark-all-read, unread badge |
| Profile | `features/profile/profile_screen.dart` | Stats, menu, sign-out |
| Edit Profile | `features/profile/edit_profile_screen.dart` | Full form, image picker, phone OTP verification |
| Payment Methods | `features/profile/payment_methods_screen.dart` | 3 saved methods, set default, remove |
| Help & Support | `features/profile/support_screen.dart` | Contact cards, 6 FAQ accordion items |

---

## Project structure

```
lib/
├── main.dart
├── app/
│   ├── app.dart                     MaterialApp, theme, entry route
│   └── theme/
│       └── app_colors.dart          All brand colors — single source of truth
├── core/
│   ├── data/
│   │   ├── products.dart            Product model + 28-product catalogue
│   │   ├── orders.dart              Order, OrderItem, TrackingStage, ParcelInfo + 4 sample orders
│   │   ├── app_state.dart           Shared cart + wishlist state (ChangeNotifier)
│   │   └── profile.dart             UserProfile model + ProfileNotifier
│   └── services/
│       └── api_service.dart         DummyJSON product + user fetch
├── backend/
│   └── firebase/
│       ├── auth/                    Empty — ready for auth_service.dart
│       ├── firestore/               Empty — ready for product/order/user services
│       ├── storage/                 Empty — ready for storage_service.dart
│       └── README.md                Full Firebase + FlutterFire CLI setup guide
└── features/
    ├── splash/
    ├── auth/
    ├── appbarnav/                   Silver frosted SliverAppBar
    ├── bottomnav/                   Floating glass pill bottom nav with cart badge
    ├── home/
    │   ├── screen/
    │   └── widgets/                 search_bar, feature_product, picks, sellers
    ├── categories/
    ├── product/
    ├── cart/
    ├── orders/                      orders, track_order, order_detail
    ├── search/
    ├── wishlist/
    ├── notifications/
    └── profile/                     profile, edit_profile, payment_methods, support

assets/
├── icons/
│   ├── logo.png
│   └── app_icon.png
└── images/
    └── Ref.jpg
```

---

## Color palette

Defined entirely in `lib/app/theme/app_colors.dart`.

| Name | Hex | Used for |
|---|---|---|
| `primary` | `#2F6FD8` | Buttons, active states, links |
| `primaryLight` | `#E8F0FE` | Chips, badge tint backgrounds |
| `primaryDark` | `#1A4EA6` | Pressed and deep accent states |
| `background` | `#F5F6F8` | Screen backgrounds |
| `surface` | `#FFFFFF` | Cards, sheets, inputs |
| `text` | `#16213E` | All primary text |
| `secondaryText` | `#6B7280` | Captions, subtitles |
| `hintText` | `#ADB5BD` | Placeholders, timestamps |
| `border` | `#E4E7EC` | Card and input borders |
| `success` | `#16A34A` | Delivered, verified, in-stock |
| `error` | `#DC2626` | Cancelled, destructive |
| `warning` | `#D97706` | Out for delivery, pending |
| `rating` | `#F59E0B` | Star ratings |

---

## Tech stack

| Item | Choice |
|---|---|
| Framework | Flutter |
| Language | Dart |
| State | `StatefulWidget` + `ChangeNotifier` — no extra packages |
| Navigation | `Navigator.push` / `Navigator.pop` with `MaterialPageRoute` |
| Images | Pexels CDN (network) + local asset fallbacks |
| Fonts | Google Fonts (included via package) |
| API | DummyJSON — products and user merged with local catalogue |
| Backend | None yet — Firebase planned |

---

## Running the app

**Requirements:** Flutter SDK `^3.13.7`, Android emulator or physical device.

```bash
git clone https://github.com/MRxSHAYAN/BabyCareApp.git
cd BabyCareApp
flutter pub get
flutter run
```

```bash
# Web
flutter run -d chrome

# Check for issues
flutter analyze

# Release APK
flutter build apk --release
# APK: build/app/outputs/flutter-apk/app-release.apk
```

---

## Project status

| Area | Status |
|---|---|
| Splash screen | Done |
| Auth — Sign In UI | Done |
| Auth — Register with phone OTP | Done |
| Home — greeting, search, quick-tag chips | Done |
| Home — categories, carousel, product grids | Done |
| Categories screen wired to AppState | Done |
| Product detail | Done |
| Cart with shared state | Done |
| Orders — history, track, detail | Done |
| Order confirmation | Done |
| Wishlist pre-loaded with 4 items | Done |
| Functional search (name, brand, category, description, sale filter) | Done |
| Notifications — mark-as-read, unread badge | Done |
| Profile — stats, menu, sign-out | Done |
| Edit Profile — form, OTP phone verify | Done |
| Payment Methods screen | Done |
| Help & Support screen with FAQ | Done |
| Privacy & Security bottom sheet | Done |
| Silver frosted SliverAppBar | Done |
| Floating glass bottom nav with cart badge | Done |
| Shared cart + wishlist state (AppState) | Done |
| Real API integration (DummyJSON) | Done |
| Google Fonts | Done |
| Firebase Auth | Planned |
| Firestore — products, orders, users | Planned |
| Firebase Storage — profile images | Planned |

---

## Firebase Integration

Follow these steps to connect Firebase after the UI is complete.

### 1. Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 2. Configure your Firebase project

```bash
flutterfire configure
```

Select your Firebase project when prompted. This generates `lib/firebase_options.dart`.

### 3. Add packages to `pubspec.yaml`

```yaml
dependencies:
  firebase_core: ^3.0.0
  firebase_auth: ^5.0.0
  cloud_firestore: ^5.0.0
  firebase_storage: ^12.0.0
  firebase_messaging: ^15.0.0
```

Then run `flutter pub get`.

### 4. Initialize in `main.dart`

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TheBabyCare());
}
```

### 5. Replace ProfileNotifier with Firestore

In `core/data/profile.dart`, update `ProfileNotifier.save()` to write to `users/{uid}` in Firestore. Load the document in `initState` and call `save()` with the fetched data.

### 6. Replace OTP dialog with real Firebase phone auth

In `_RegisterForm._sendOtp()`, call `FirebaseAuth.instance.verifyPhoneNumber(...)` and store the `verificationId`. In `OtpDialog._verify()`, create `PhoneAuthCredential(verificationId: ..., smsCode: entered)` and call `signInWithCredential`.

### 7. Add CartNotifier and WishlistNotifier persistence

Create `CartNotifier` and `WishlistNotifier` using the same `ChangeNotifier` pattern as `ProfileNotifier`. On each change, write the updated list to `users/{uid}/cart` and `users/{uid}/wishlist` in Firestore.

---

## Commit history

| Commit | Description |
|---|---|
| `latest` | feat: add-to-cart wired, API fallback, quick-tags, payment/support screens, notifications, profile menus |
| `486c7cc` | fix: sign-out visibility, OTP flows, silver app bar, home greeting |
| `b878925` | feat: complete frontend + add backend folder structure |
| `ad548a0` | Project UI complete (almost) |

---

## Documents

| File | Contents |
|---|---|
| `README.md` | This file — quick start, structure, status |
| `PROJECTDOC.md` | Full project document — every screen, navigation, models, plans |
| `TEAM.md` | Team members and institute details |
| `lib/backend/firebase/README.md` | Firebase setup guide |

---

*TheBabyHub — Aptech eProject — Flutter & Dart*
