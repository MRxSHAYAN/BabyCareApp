# TheBabyHub — Project Details

**Institute:** Aptech Computer Education  
**Type:** Mobile Application (Flutter / Dart)  
**Purpose:** eProject — semester final project  
**Repository:** https://github.com/MRxSHAYAN/BabyCareApp

---

## About the App

TheBabyHub is a baby products e-commerce app for parents and caregivers. It covers the full shopping experience — browse products by category, search, view product details, manage a cart and wishlist, place orders, and track deliveries through a step-by-step timeline. The profile section lets users manage personal info, payment methods, and app preferences.

The app is built entirely in Flutter with no third-party state management packages. All screens are complete and navigable. A Firebase backend is written and ready to activate — currently the app runs on local data and a DummyJSON API for products and user profile.

---

## Screens

| # | Screen | What it does |
|---|---|---|
| 1 | Splash | Animated logo, navigates to Auth after 2 seconds |
| 2 | Sign In | Email + password login |
| 3 | Register | Two-step: fill details → verify phone OTP |
| 4 | Home | Greeting, search bar, quick-tag chips, category filters, banner carousel, product grids |
| 5 | Categories | Filter by category, full product list with cart + wishlist buttons |
| 6 | Product Detail | Product image, size/variant selection, quantity, add to cart, wishlist toggle |
| 7 | Cart | All added items, quantity controls, order summary, checkout button |
| 8 | Payment | Delivery address form, payment method selection (JazzCash / Easypaisa / Card / COD) |
| 9 | Order Confirmation | Success screen with generated order ID and estimated delivery date |
| 10 | Orders | Full order history with status badges |
| 11 | Track Order | 7-stage delivery timeline, parcel info, action buttons |
| 12 | Order Detail | Itemised product list, price breakdown, shipping info |
| 13 | Wishlist | Saved products, add to cart directly from wishlist |
| 14 | Notifications | Order and promo alerts, tap to mark read, mark all read |
| 15 | Profile | User stats, menu, sign out |
| 16 | Edit Profile | Full form with field validation, phone OTP verification |
| 17 | Payment Methods | Saved methods, set default, remove |
| 18 | Help & Support | FAQ accordion, Live Chat and Email contact cards |
| 19 | Search | Searches by product name, brand, category — also matches sale items |

---

## Project Structure

```
lib/
├── main.dart
│
├── app/
│   ├── app.dart                   MaterialApp, theme, Nunito font
│   └── theme/
│       └── app_colors.dart        All colors — single source of truth
│
├── core/
│   ├── data/
│   │   ├── products.dart          Product model + 28-product catalogue
│   │   ├── orders.dart            Order models + 4 sample orders
│   │   ├── profile.dart           UserProfile model + ProfileNotifier
│   │   └── app_state.dart         Shared cart and wishlist (ChangeNotifier)
│   └── services/
│       └── api_service.dart       DummyJSON API — products + user profile
│
├── backend/
│   └── firebase/
│       ├── auth/
│       │   └── auth_service.dart  Sign in, register, phone OTP, sign out
│       ├── firestore/
│       │   ├── user_service.dart  Read / write user profile
│       │   ├── order_service.dart Fetch and place orders
│       │   ├── product_service.dart Fetch products, seed catalogue
│       │   └── cart_service.dart  Persist cart per user
│       └── storage/
│           └── storage_service.dart Profile picture upload / delete
│
└── features/
    ├── splash/
    ├── auth/
    ├── appbarnav/        Frosted glass collapsible app bar
    ├── bottomnav/        Floating pill bottom nav with cart badge
    ├── home/
    │   ├── screen/
    │   └── widgets/      search bar, banner carousel, product grids
    ├── categories/
    ├── product/
    ├── cart/
    ├── payment/
    ├── orders/
    ├── wishlist/
    ├── notifications/
    ├── search/
    └── profile/
```

---

## Color Palette

Defined in `lib/app/theme/app_colors.dart`. Never use raw hex in feature files.

| Token | Hex | Use |
|---|---|---|
| `primary` | `#2F6FD8` | Buttons, active icons, links |
| `primaryLight` | `#E8F0FE` | Chip backgrounds, badge tints |
| `primaryDark` | `#1A4EA6` | Pressed states |
| `background` | `#F5F6F8` | Screen backgrounds |
| `surface` | `#FFFFFF` | Cards, bottom sheets, inputs |
| `text` | `#16213E` | All primary text |
| `secondaryText` | `#6B7280` | Captions, subtitles |
| `hintText` | `#ADB5BD` | Placeholders, timestamps |
| `border` | `#E4E7EC` | Card and input borders |
| `success` | `#16A34A` | Delivered, verified, in stock |
| `error` | `#DC2626` | Cancelled, destructive actions |
| `warning` | `#D97706` | Out for delivery, pending |
| `rating` | `#F59E0B` | Star ratings |

---

## State Management

No external packages — plain Flutter only.

| What | How |
|---|---|
| Cart + Wishlist | `AppState extends ChangeNotifier` — created in `HomeScreen`, passed down by constructor |
| User profile | `ProfileNotifier extends ChangeNotifier` — same pattern |
| Tab index | `StatefulWidget` in `HomeScreen` |
| Form state, loading flags | `StatefulWidget` in each screen |
| Profile screen rebuild | `AnimatedBuilder` on `ProfileNotifier` |

---

## Navigation Flow

```
SplashScreen
  └── AuthScreen (Sign In / Register)
        └── HomeScreen (5-tab IndexedStack)
              ├── Home tab
              │     └── ProductDetailScreen
              ├── Categories tab
              │     └── ProductDetailScreen
              ├── Cart tab
              │     └── PaymentScreen
              │           └── OrderConfirmationScreen
              ├── Orders tab
              │     ├── TrackOrderScreen
              │     └── OrderDetailScreen
              └── Profile tab
                    ├── EditProfileScreen
                    ├── PaymentMethodsScreen
                    ├── NotificationsScreen
                    └── SupportScreen
```

Navigation method: `Navigator.push / pop` with `MaterialPageRoute`.  
`IndexedStack` keeps all 5 tabs alive so scroll position and state are preserved when switching tabs.

---

## Data Models

**Product** — id, name, brand, category, size, description, price (PKR int), originalPrice, rating, reviewCount, imageUrl, isAvailable, cardBg

**Order** — id, date, status (8 values), address, city, paymentMethod, isPaid, deliveryCharge, discount, items (List\<OrderItem\>), parcel (ParcelInfo)

**OrderItem** — productId, name, brand, size, unitPrice, qty, imageUrl

**UserProfile** — fullName, username, email, phone, dateOfBirth, gender, address, city, postalCode, country, imageBytes, networkImageUrl

**CartItem** — product (Product), qty

---

## API

`lib/core/services/api_service.dart` calls `https://dummyjson.com`:

- `GET /products?limit=20` — fetches products, maps to local Product model (price × 280 → PKR)
- `GET /users/1` — fetches a sample user, maps to UserProfile

Both calls fall back silently to local data if the network is unavailable.

---

## Firebase — How to Connect

All service files are at `lib/backend/firebase/`. The Firebase code is written inside each method, just commented out. Steps to activate:

**1. Install FlutterFire CLI**
```bash
dart pub global activate flutterfire_cli
```

**2. Connect your project**
```bash
flutterfire configure
```
This creates `firebase_options.dart` and `google-services.json` automatically.

**3. Add packages to pubspec.yaml**
```yaml
firebase_core: ^3.0.0
firebase_auth: ^5.0.0
cloud_firestore: ^5.0.0
firebase_storage: ^12.0.0
```

**4. Update main.dart**
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const TheBabyCare());
}
```

**5. Uncomment Firebase lines**  
Open each file in `lib/backend/firebase/` and uncomment the Firebase code blocks.

**6. Seed the product catalogue**  
Call `ProductService().seedProducts()` once from a temporary button or admin screen. This pushes all 28 local products to Firestore.

---

## Firestore Collections

**users/{uid}**
```
fullName, username, email, phone, photoUrl
dateOfBirth, gender, address, city, postalCode, country
createdAt, updatedAt
```

**products/{productId}**
```
id, name, brand, category, size, description
price, originalPrice, rating, reviewCount, imageUrl, isAvailable
createdAt
```

**orders/{orderId}**
```
userId, date, status, address, city
paymentMethod, isPaid, deliveryCharge, discount

  sub-collection: items/{itemId}
    productId, name, brand, size, unitPrice, qty, imageUrl

  sub-collection: parcel/info
    trackingNumber, courier, deliveryPartner
    estimatedDelivery, currentLocation
```

**users/{uid}/cart/{productId}**
```
productId, qty
```

---

## Build and Run

```bash
# Install dependencies
flutter pub get

# Run on device or emulator
flutter run

# Check for issues
flutter analyze

# Release APK
flutter build apk --release
# File: build/app/outputs/flutter-apk/app-release.apk

# Release APK split by architecture (smaller size)
flutter build apk --release --split-per-abi
```

---

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1
  http: ^1.2.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  flutter_launcher_icons: ^0.14.4
```

Add these when connecting Firebase:
```yaml
  firebase_core: ^3.0.0
  firebase_auth: ^5.0.0
  cloud_firestore: ^5.0.0
  firebase_storage: ^12.0.0
  image_picker: ^2.1.0
```
