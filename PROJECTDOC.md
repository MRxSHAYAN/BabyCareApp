# TheBabyHub — Project Document

**Type:** Flutter Mobile Application (Android / iOS / Web)
**Purpose:** Aptech eProject — Mobile Application Development
**Repository:** https://github.com/MRxSHAYAN/BabyCareApp

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [App Identity](#2-app-identity)
3. [Folder Structure](#3-folder-structure)
4. [Navigation Map](#4-navigation-map)
5. [Screens — Current](#5-screens--current)
6. [Screens — Planned](#6-screens--planned)
7. [Data Models](#7-data-models)
8. [State Management](#8-state-management)
9. [Color System](#9-color-system)
10. [Assets](#10-assets)
11. [Bottom Navigation](#11-bottom-navigation)
12. [Top App Bar](#12-top-app-bar)
13. [Dependencies](#13-dependencies)
14. [Firebase Integration Plan](#14-firebase-integration-plan)
15. [Known Limitations](#15-known-limitations)
16. [Build and Run](#16-build-and-run)
17. [Submission Checklist](#17-submission-checklist)

---

## 1. Project Overview

TheBabyHub is a mobile e-commerce application built for parents and caregivers to browse, search, and purchase baby and infant products. The app covers the complete shopping journey from product discovery through order tracking.

The current version is UI-complete with realistic dummy data. All screens are built and navigable. The backend (Firebase) is planned and documented but not yet connected.

**What works now:**
- Browse products by category
- View full product details
- Manage a cart with quantity controls
- View order history and track orders through a 7-stage timeline
- Save products to a wishlist
- View and edit a user profile
- Receive in-app notifications

**What is planned:**
- Real Firebase authentication
- Firestore database for products, orders, and user data
- Firebase Storage for profile pictures
- Real search functionality
- Payment integration

---

## 2. App Identity

| Field | Value |
|---|---|
| App name | TheBabyHub |
| Flutter package | `babycare` |
| Bundle ID (Android) | `com.example.babycare` |
| Entry point | `lib/main.dart` → `lib/app/app.dart` → `SplashScreen` |
| Primary color | `#2F6FD8` (blue) |
| Font | Roboto (system default) |
| Min SDK (Android) | 21 |
| Flutter SDK | `^3.13.7` |

---

## 3. Folder Structure

```
TheBabyHub/
│
├── lib/
│   ├── main.dart                       App entry point
│   │
│   ├── app/
│   │   ├── app.dart                    MaterialApp, theme, entry route
│   │   └── theme/
│   │       └── app_colors.dart         All brand colors (single source of truth)
│   │
│   ├── core/
│   │   └── data/
│   │       ├── products.dart           Product model + 28-product catalogue
│   │       ├── orders.dart             Order model, tracking stages, sample orders
│   │       └── profile.dart            UserProfile model + ProfileNotifier
│   │
│   ├── backend/
│   │   └── firebase/
│   │       ├── auth/                   (empty — ready for auth service)
│   │       ├── firestore/              (empty — ready for database services)
│   │       ├── storage/                (empty — ready for storage service)
│   │       └── README.md               Firebase setup guide
│   │
│   └── features/
│       ├── splash/
│       │   └── splash_screen.dart
│       │
│       ├── auth/
│       │   └── auth_screen.dart
│       │
│       ├── appbarnav/
│       │   └── appbar_nav.dart         Reusable top app bar
│       │
│       ├── bottomnav/
│       │   └── bottom_nav.dart         Reusable floating bottom nav
│       │
│       ├── home/
│       │   ├── screen/
│       │   │   └── home_screen.dart    5-tab shell + home content
│       │   └── widgets/
│       │       ├── search_bar_widget.dart
│       │       ├── categories_section.dart
│       │       ├── feature_product.dart    Banner carousel
│       │       ├── popular_picks_section.dart
│       │       └── best_sellers_section.dart
│       │
│       ├── categories/
│       │   └── categories_screen.dart
│       │
│       ├── product/
│       │   └── product_detail_screen.dart
│       │
│       ├── cart/
│       │   └── cart_screen.dart
│       │
│       ├── orders/
│       │   ├── orders_screen.dart
│       │   ├── track_order_screen.dart
│       │   └── order_detail_screen.dart
│       │
│       ├── wishlist/
│       │   └── wishlist_screen.dart
│       │
│       ├── notifications/
│       │   └── notifications_screen.dart
│       │
│       └── profile/
│           ├── profile_screen.dart
│           └── edit_profile_screen.dart
│
├── assets/
│   ├── icons/
│   │   ├── logo.png                    App logo — used in splash, app bar, auth
│   │   └── app_icon.png                Launcher icon
│   └── images/
│       └── Ref.jpg                     UI reference image
│
├── android/                            Android project files
├── ios/                                iOS project files
│
├── README.md                           Quick start guide
├── PROJECTDOC.md                       This file
├── TEAM.md                             Team members
└── pubspec.yaml                        Dependencies and assets
```

---

## 4. Navigation Map

```
SplashScreen
    └── AuthScreen (Sign In / Register)
            └── HomeScreen  ←─────────────────────────────────────────┐
                    │                                                   │
                    ├── [Tab 0] HomePage                               │
                    │       └── ProductDetailScreen                    │
                    │                                                   │
                    ├── [Tab 1] CategoriesScreen                       │
                    │       └── ProductDetailScreen                    │
                    │                                                   │
                    ├── [Tab 2] CartScreen                             │
                    │                                                   │
                    ├── [Tab 3] OrdersScreen                           │
                    │       ├── TrackOrderScreen                       │
                    │       │       └── OrderDetailScreen              │
                    │       └── OrderDetailScreen                      │
                    │                                                   │
                    └── [Tab 4] ProfileScreen                          │
                            ├── EditProfileScreen                      │
                            └── AuthScreen (Sign Out) ────────────────┘

From AppbarNav (always visible on Home tab):
    └── NotificationsScreen

From WishlistScreen (accessible from Profile menu — planned):
    └── ProductDetailScreen
```

**Navigation method:** Flutter `Navigator.push` / `Navigator.pop` with `MaterialPageRoute`. No named routes. No routing package.

**State preservation:** `IndexedStack` keeps all five tab screens alive so cart items and scroll positions are not lost when switching tabs.

---

## 5. Screens — Current

### Splash Screen
**File:** `features/splash/splash_screen.dart`
**Purpose:** First screen shown on app launch. Displays the app logo and name with a fade + scale animation, then auto-navigates to the Auth screen after 2.2 seconds.
**Key detail:** Uses `AnimationController` + `Timer`. Disposes both on unmount to prevent memory leaks.

---

### Auth Screen
**File:** `features/auth/auth_screen.dart`
**Purpose:** Handles Sign In and Register in a single screen using a `TabController`.

**Sign In:** Email + password fields, Forgot password link, Sign In button, Google button (UI only). Navigates to `HomeScreen` on submit.

**Register — two-step OTP flow:**
- Step 1: full name, phone, email, password, confirm password → tap **Send OTP**. Client-side validation runs first. A demo 6-digit OTP is generated locally and shown in a `SnackBar`.
- Step 2: 6 individual digit boxes (`_OtpBox`), Verify & Create Account button, Resend link, back link to step 1. Correct OTP navigates to `HomeScreen`.
- Replace the local OTP with Firebase phone verification when Firebase Auth is connected.

---

### Home Screen (Shell)
**File:** `features/home/screen/home_screen.dart`
**Purpose:** The main app shell. Owns the `IndexedStack` for the five tabs and the `ProfileNotifier` instance. Passes the notifier to `ProfileScreen`.
**Bottom nav:** `BottomNav` widget from `features/bottomnav/bottom_nav.dart`.

---

### Home Tab (content inside Home Screen)
**Widget:** `_HomePage` inside `home_screen.dart`
**Sections:**
- `AppbarNav` — silver frosted `SliverAppBar`, collapses on scroll. First sliver in `CustomScrollView`.
- `_GreetingSection` — time-of-day greeting, two-line headline, `SearchBarWidget`, horizontal quick-tag row
- `CategoriesSection` — 6 horizontal category circles, tap to filter (UI only)
- `FeatureProduct` — auto-scrolling banner carousel (3 banners, `PageView`)
- `PopularPicksSection` — horizontal scroll of 4 product cards
- `BestSellersSection` — 2-column product grid

---

### Categories Screen
**File:** `features/categories/categories_screen.dart`
**Purpose:** Browse products by category. Horizontal filter chips at the top select a category; the list below shows products for that category. Each row card opens Product Detail.
**Data:** Self-contained `_Category` and `_Product` classes in the same file (not connected to `core/data/products.dart` yet — this is a known gap listed in Section 15).

---

### Product Detail Screen
**File:** `features/product/product_detail_screen.dart`
**Purpose:** Full product view. Accepts `name`, `brand`, `price`, `imageUrl`, and `tint` color as constructor parameters.
**Sections:** Collapsible image hero (`SliverAppBar`), brand chip, star rating, name and price, size chips, variant chips, description, feature highlights, pinned bottom bar with qty selector and Add to Cart button.

---

### Cart Screen
**File:** `features/cart/cart_screen.dart`
**Purpose:** Shows items in the cart with quantity controls, subtotal, delivery cost, and total. Checkout button is UI only.
**State:** `StatefulWidget` — item list lives in screen state. Items are lost if the app restarts (no persistence yet).

---

### Orders Screen
**File:** `features/orders/orders_screen.dart`
**Purpose:** Shows order history. Each card shows the order ID, date, item count, total, and status badge. Tapping a card opens Order Detail. The Track Order button appears for active orders.
**Data source:** `core/data/orders.dart` → `sampleOrders` list.

---

### Track Order Screen
**File:** `features/orders/track_order_screen.dart`
**Purpose:** Full parcel tracking view for one order.
**Sections:**
- Status card — current status, subtitle, estimated delivery
- Delivery progress — 7-stage vertical timeline with icons, timestamps, and connecting lines
- Parcel information — tracking number, courier, partner, current location
- Delivery address
- Order actions — View Details, Download Invoice, Contact Support, Buy Again, Continue Shopping, Cancel Order (with confirmation dialog)
**Data source:** `Order` object passed from Orders Screen.

---

### Order Detail Screen
**File:** `features/orders/order_detail_screen.dart`
**Purpose:** Itemized breakdown of one order.
**Sections:** Order meta (ID, date, items), ordered items list (image, name, qty, price), price summary (subtotal, delivery, discount, total), shipping address and payment status.

---

### Wishlist Screen
**File:** `features/wishlist/wishlist_screen.dart`
**Purpose:** Shows saved products. Add to Cart button toggles between primary and success state with animation.
**State:** Wishlist data is hardcoded. No connection to a shared wishlist state yet.

---

### Notifications Screen
**File:** `features/notifications/notifications_screen.dart`
**Purpose:** Shows order and promotional alerts. New notifications have a blue tint card and a blue dot indicator.
**Data:** Hardcoded list of 4 notifications. Mark all read is UI only.

---

### Profile Screen
**File:** `features/profile/profile_screen.dart`
**Purpose:** Shows user avatar, name, email, phone, stats (Orders / Wishlist / Reviews), and account menu. Edit button and Personal Info row both navigate to Edit Profile. Sign Out navigates back to Auth.
**State:** Driven by `ProfileNotifier` via `AnimatedBuilder` — rebuilds automatically when the profile is saved.

---

### Edit Profile Screen
**File:** `features/profile/edit_profile_screen.dart`
**Purpose:** Full profile editing form. Pre-fills all fields from the current `ProfileNotifier` state.
**Fields:** Full name (required), username (required), email (required + format validation), phone (required + digit count validation), date of birth (date picker, optional), gender (dropdown, optional), address, city, postal code, country (all optional).
**Image:** Tapping the avatar opens a bottom sheet — Choose from Gallery or Remove Photo. Gallery currently loads `assets/icons/logo.png` as a demo (replace `_loadDemoImage()` with `image_picker` when ready).
**Phone OTP:** A "Verify Phone Number" outlined button sits below the phone field. Tapping it sends a demo OTP (shown in a `SnackBar`) and opens `OtpDialog`. On success the button is replaced by a green "Phone number verified" banner and the field gets a green border.
**`OtpDialog` (public class):** A `Dialog` with 6 `_OtpCell` boxes, error message, Cancel and Verify buttons. Exported from this file and also used by `_RegisterForm` in `auth_screen.dart`.
**Save flow:** Validates → 700 ms loading state → calls `notifier.save()` → shows success `SnackBar` → pops.

---

## 6. Screens — Planned

These screens are not built yet. They are listed here so future development has a clear starting point.

### Search Results Screen
**Planned file:** `features/search/search_screen.dart`
**Purpose:** Show filtered products matching a search query.
**Input:** Search string from `SearchBarWidget`.
**Data source:** Filter `core/data/products.dart → allProducts` by name or brand.

---

### Payment Screen
**Planned file:** `features/payment/payment_screen.dart`
**Purpose:** Complete a purchase from the cart.
**Fields:** Delivery address, payment method selection (JazzCash, Easypaisa, Card, COD).
**Leads to:** Order Confirmation Screen.

---

### Order Confirmation Screen
**Planned file:** `features/orders/order_confirmation_screen.dart`
**Purpose:** Show a success state after a successful checkout. Display order ID and estimated delivery.
**Leads to:** Home or Orders tab.

---

### Product Reviews Screen
**Planned file:** `features/product/product_reviews_screen.dart`
**Purpose:** Show all reviews for a product. Allow logged-in users to submit a review.
**Data source:** Firestore subcollection `products/{id}/reviews`.

---

### Address Book Screen
**Planned file:** `features/profile/address_book_screen.dart`
**Purpose:** Manage multiple delivery addresses. Set a default address used at checkout.

---

### Payment Methods Screen
**Planned file:** `features/profile/payment_methods_screen.dart`
**Purpose:** View and manage saved payment methods.

---

### Help & Support Screen
**Planned file:** `features/profile/support_screen.dart`
**Purpose:** FAQ list and a contact form or chat link.

---

### Onboarding Screen (optional)
**Planned file:** `features/onboarding/onboarding_screen.dart`
**Purpose:** 3-step introduction shown only on first launch. Uses `shared_preferences` to track whether it has been shown.

---

## 7. Data Models

### Product (`core/data/products.dart`)

```dart
class Product {
  final String id;         // e.g. 'p001'
  final String name;
  final String brand;
  final String category;   // matches Category constants
  final String size;       // e.g. '200 ml', '0–3 months'
  final String description;
  final int price;         // PKR, integer — no floating point
  final int? originalPrice; // non-null = active discount
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isAvailable;
  final Color cardBg;      // UI only — not in Firestore
}
```

**Helpers on Product:** `formattedPrice`, `formattedOriginal`, `discountPercent`, `discountLabel`
**Catalogue size:** 28 products across 7 categories
**Filter helpers:** `byCategory(String)`, `bestSellers`, `popularPicks`, `discounted`

---

### OrderItem (`core/data/orders.dart`)

```dart
class OrderItem {
  final String productId;
  final String name;
  final String brand;
  final String size;
  final int unitPrice;   // PKR
  final int qty;
  final String imageUrl;
  final Color cardBg;    // UI only
}
// Computed: lineTotal, formattedUnitPrice, formattedLineTotal
```

---

### Order (`core/data/orders.dart`)

```dart
class Order {
  final String id;             // e.g. '#TBH-10234'
  final String date;
  final OrderStatus status;
  final String address;
  final String city;
  final String paymentMethod;
  final bool isPaid;
  final int deliveryCharge;    // PKR, 0 = free
  final int discount;          // PKR, 0 = none
  final List<OrderItem> items;
  final ParcelInfo parcel;
}
// Computed: subtotal, total, formattedSubtotal, formattedDelivery,
//           formattedDiscount, formattedTotal, itemCount, timeline
```

**OrderStatus values:** `placed`, `confirmed`, `preparing`, `packed`, `shipped`, `outForDelivery`, `delivered`, `cancelled`
**Timeline:** `Order.timeline` returns a `List<TrackingStage>` built from the current status. Each stage has a title, description, icon, optional timestamp, and `StageState` (completed / current / upcoming).
**Sample orders:** 4 orders in `sampleOrders` list covering delivered, in-transit, and cancelled states.

---

### UserProfile (`core/data/profile.dart`)

```dart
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
  final List<int>? imageBytes;       // locally picked image — UI only
  final String? networkImageUrl;     // Firestore would store a Storage URL here
}
```

---

### ProfileNotifier (`core/data/profile.dart`)

```dart
class ProfileNotifier extends ChangeNotifier {
  UserProfile get profile;
  void save(UserProfile updated);       // updates in memory, notifies listeners
  void removeProfilePicture();          // clears both image fields
}
```

The notifier is created once in `HomeScreen` and passed by constructor to `ProfileScreen` and `EditProfileScreen`. No global state, no `InheritedWidget`, no packages needed.

---

## 8. State Management

The app uses plain Flutter state — no Riverpod, Provider, Bloc, or GetX.

| Screen | State type | Why |
|---|---|---|
| HomeScreen | `StatefulWidget` | Owns tab index |
| CategoriesScreen | `StatefulWidget` | Selected category index |
| CartScreen | `StatefulWidget` | Item list + quantities |
| ProductDetailScreen | `StatefulWidget` | Qty, size/variant selection, wishlist toggle |
| WishlistScreen | `StatelessWidget` | Data is `const` for now |
| EditProfileScreen | `StatefulWidget` | All form controllers + saving flag |
| ProfileScreen | `AnimatedBuilder` on `ProfileNotifier` | Rebuilds when profile is saved |

**When Firebase is added:** Keep `ChangeNotifier` for `ProfileNotifier`. Add similar notifiers for Cart and Wishlist. Consider `StreamBuilder` directly on Firestore streams for Orders.

---

## 9. Color System

**Single file:** `lib/app/theme/app_colors.dart`

**Rule:** Never hardcode a `Color(0xFF...)` value in a feature file. Always reference `AppColors.*`. The only exception is `Color(0xFF1E3A5F)` in `feature_product.dart` for the third banner background, which is a one-off brand variant.

All category tint colors (`catClothing`, `catFeeding`, etc.) are intentionally desaturated so the product image is the visual focus, not the background.

---

## 10. Assets

| Path | Used in |
|---|---|
| `assets/icons/logo.png` | Splash, Auth, App bar logo, Edit profile placeholder |
| `assets/icons/app_icon.png` | Launcher icon, error fallback for logo |
| `assets/images/Ref.jpg` | UI reference — not shown in app |

**Rule:** Any place that previously used `Icons.child_care_rounded` or a generic person icon as a fallback now uses `app_icon.png` instead. All logos and avatars fall back to a real asset, not a drawn icon.

---

## 11. Bottom Navigation

**File:** `features/bottomnav/bottom_nav.dart`
**Widget:** `BottomNav`

A floating, frosted-glass pill. Uses `BackdropFilter` with `ImageFilter.blur(24, 24)`. Surface color at 92% opacity. Two-layer box shadow for elevation. All five items are icon-only — no labels.

**Active state:** Filled primary-blue `AnimatedContainer` (46 × 46, border radius 16) with the filled icon variant in white.
**Inactive state:** Transparent background, outlined icon in `secondaryText`.
**Animation:** `AnimatedContainer` 220 ms, `Curves.easeInOut`.

**Tabs (in order):**
1. Home — `Icons.home_outlined` / `Icons.home_rounded`
2. Categories — `Icons.grid_view_outlined` / `Icons.grid_view_rounded`
3. Cart — `Icons.shopping_bag_outlined` / `Icons.shopping_bag_rounded`
4. Orders — `Icons.receipt_long_outlined` / `Icons.receipt_long_rounded`
5. Profile — `Icons.person_outline_rounded` / `Icons.person_rounded`

**Positioning:** `extendBody: true` on the `Scaffold` lets the bar float over content. Bottom padding is `MediaQuery.padding.bottom + 8` to clear the system navigation bar.

---

## 12. Top App Bar

**File:** `features/appbarnav/appbar_nav.dart`
**Widget:** `AppbarNav`

Shown only on the Home tab (not in the shell — it is part of `_HomePage`'s `CustomScrollView`).

**Left:** App logo (`assets/icons/logo.png`) + "TheBabyHub" wordmark (RichText with colored segments).
**Right:** Notification bell → `NotificationsScreen`, User avatar (network image, falls back to `assets/icons/logo.png`).

---

## 13. Dependencies

**Current `pubspec.yaml` dependencies:**

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  flutter_launcher_icons: ^0.14.4
```

No third-party runtime packages are used. Everything is built with the Flutter SDK.

**Planned additions when Firebase is connected:**

```yaml
firebase_core: ^3.0.0
firebase_auth: ^5.0.0
cloud_firestore: ^5.0.0
firebase_storage: ^12.0.0
image_picker: ^2.1.0        # for real gallery access in Edit Profile
shared_preferences: ^2.2.0  # for onboarding seen flag
```

---

## 14. Firebase Integration Plan

The folder structure is in place at `lib/backend/firebase/`. The step-by-step setup guide is in `lib/backend/firebase/README.md`.

**What to put where:**

| Service | File to create |
|---|---|
| Sign in / register | `lib/backend/firebase/auth/auth_service.dart` |
| User profile read/write | `lib/backend/firebase/firestore/user_service.dart` |
| Products catalogue | `lib/backend/firebase/firestore/product_service.dart` |
| Orders read/write | `lib/backend/firebase/firestore/order_service.dart` |
| Profile picture upload | `lib/backend/firebase/storage/storage_service.dart` |

**ProfileNotifier integration path:**
1. In `initState` or `ProfileNotifier` constructor, call `user_service.dart` to load the user document from Firestore.
2. In `ProfileNotifier.save()`, call `user_service.dart` to write the updated document.
3. If `imageBytes` is set, upload to Storage, get the URL, store it in the document.

No changes are needed in `ProfileScreen` or `EditProfileScreen` — they talk to the notifier, not Firebase directly.

---

## 15. Known Limitations

| Item | Description |
|---|---|
| Duplicate product data | `categories_screen.dart` has its own `_Product` class and data. It should be refactored to use `core/data/products.dart` once Firestore is added. |
| Cart is not shared state | Items added from Product Detail or Wishlist don't appear in Cart. A `CartNotifier` (like `ProfileNotifier`) is needed. |
| Wishlist is not shared state | The wishlist heart on product cards doesn't sync with the Wishlist screen. |
| Search is not functional | The search bar accepts input but does not filter products. |
| Image picker is a demo | `EditProfileScreen._loadDemoImage()` loads the app logo instead of the gallery. Replace with `image_picker` when adding the package. |
| Notifications are static | "Mark all read" does nothing. Notification data is hardcoded. |
| No persistence | Cart items, wishlist, and profile edits are lost on app restart until Firebase is connected. |
| Orders are sample data | `sampleOrders` in `core/data/orders.dart` is a static list. It needs a Firestore service to become real. |

---

## 16. Build and Run

```bash
# Install dependencies
flutter pub get

# Run on a connected device or emulator
flutter run

# Run on Chrome
flutter run -d chrome

# Check for issues
flutter analyze

# Run tests (if any)
flutter test

# Clean build artifacts
flutter clean

# Release APK
flutter build apk --release
# APK location: build/app/outputs/flutter-apk/app-release.apk

# Split APK by CPU architecture (smaller file size)
flutter build apk --release --split-per-abi
# Use: app-arm64-v8a-release.apk for most modern Android phones
```

---

## 17. Submission Checklist

Follow the actual instructions provided by your institute. This list covers standard Flutter project submission steps.

- [ ] Run `flutter analyze` — zero issues
- [ ] Run `flutter test` — no failures
- [ ] Test all five nav tabs on a physical device or emulator
- [ ] Test Track Order timeline on the shipped order (#TBH-10198)
- [ ] Test Edit Profile — fill form, tap Save, verify Profile screen updates
- [ ] Check for yellow-and-black overflow indicators on small screens
- [ ] Run `flutter build apk --release` — build succeeds
- [ ] Install APK on an Android device and smoke-test
- [ ] Run `flutter clean` before zipping source code
- [ ] Include `README.md`, `PROJECTDOC.md`, and `TEAM.md` in submission
- [ ] Fill in `TEAM.md` with actual team member details

---

*TheBabyHub — Project Document — last updated with current project state*
