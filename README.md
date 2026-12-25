# TheBabyHub

A Flutter e-commerce app for baby and infant products — built as an Aptech eProject.

---

## What it does

Parents and caregivers can browse products by category, search, manage a cart and wishlist, track orders through a 7-stage timeline, and manage their profile. The app is fully complete with real API data from DummyJSON and a Firebase backend ready to activate.

---

## Screens

| Screen | Notes |
|---|---|
| Splash | Animated logo, auto-navigates to Auth |
| Sign In / Register | Email + password, phone OTP verification |
| Home | Greeting, search, quick-tags, categories, banner carousel, product grids |
| Categories | Filter chips, product list wired to cart + wishlist |
| Product Detail | Hero image, size/variant chips, qty, add to cart, wishlist |
| Cart | Live items from AppState, qty controls, checkout |
| Payment | Address form, payment method picker, place order |
| Order Confirmation | Order ID, estimated delivery |
| Orders | Order history with status badges |
| Track Order | 7-stage timeline, parcel info |
| Order Detail | Items, price summary, shipping, payment |
| Wishlist | Saved items, add to cart |
| Notifications | Order + promo alerts, mark as read |
| Profile | Stats, menu, sign out |
| Edit Profile | Full form, phone OTP verify |
| Payment Methods | Saved methods, set default, remove |
| Help & Support | FAQ accordion, contact cards |
| Search | Filters by name, brand, category |

---

## Run

```bash
flutter pub get
flutter run

# Release APK
flutter build apk --release
```

**Requirements:** Flutter SDK `^3.13.7`, Android emulator or device.

---

## Tech Stack

| Item | Choice |
|---|---|
| Framework | Flutter |
| Language | Dart |
| Font | Nunito (Google Fonts) |
| State | `ChangeNotifier` — no extra packages |
| Navigation | `Navigator.push / pop` |
| Icons | Flutter Material Icons |
| API | DummyJSON (products + user profile) |
| Backend | Firebase — ready to activate |

---

## Connect Firebase

All service files are written and ready at `lib/backend/firebase/`.

```bash
# 1. Install FlutterFire CLI
dart pub global activate flutterfire_cli

# 2. Connect your Firebase project
flutterfire configure
```

Then add to `pubspec.yaml`:
```yaml
firebase_core: ^3.0.0
firebase_auth: ^5.0.0
cloud_firestore: ^5.0.0
firebase_storage: ^12.0.0
```

Update `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const TheBabyCare());
}
```

Then uncomment the Firebase lines inside each service file — that's it.  
Run `ProductService().seedProducts()` once to push the product catalogue to Firestore.

---

## Project Status

| Area | Status |
|---|---|
| All 18 screens | ✅ Done |
| Shared cart + wishlist | ✅ Done |
| Add to cart from every screen | ✅ Done |
| Functional search + quick-tags | ✅ Done |
| Payment + order confirmation | ✅ Done |
| Notifications mark-as-read | ✅ Done |
| Profile menu all wired | ✅ Done |
| Real API (DummyJSON) | ✅ Done |
| Google Fonts (Nunito) | ✅ Done |
| Firebase backend files | ✅ Ready to activate |
| Firebase connected | ⬜ Pending |

---

## Documents

| File | Contents |
|---|---|
| `README.md` | This file |
| `DETAILS.md` | Full structure, colors, schema, Firebase steps |
| `TEAM.md` | Team members and institute info |
