# TheBabyHub — Project Document

**Type:** Flutter Mobile Application (Android / iOS / Web)
**Purpose:** Aptech eProject — Mobile Application Development
**Repository:** https://github.com/MRxSHAYAN/BabyCareApp
**Last updated:** reflects commit `486c7cc`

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
10. [Assets and Icon Rules](#10-assets-and-icon-rules)
11. [Bottom Navigation](#11-bottom-navigation)
12. [Top App Bar](#12-top-app-bar)
13. [OTP Verification System](#13-otp-verification-system)
14. [Dependencies](#14-dependencies)
15. [Firebase Integration Plan](#15-firebase-integration-plan)
16. [Known Limitations](#16-known-limitations)
17. [Build and Run](#17-build-and-run)
18. [Submission Checklist](#18-submission-checklist)

---

## 1. Project Overview

TheBabyHub is a mobile e-commerce application for parents and caregivers to browse, search, and purchase baby and infant products. It covers the full shopping journey from discovery through order tracking.

The current version is UI-complete with realistic dummy data. All screens are built and navigable. Firebase backend integration is prepared (folder structure + setup guide) but not yet connected.

**What works now:**
- Browse and filter products by category
- Full product detail view with size, variant, and quantity selection
- Cart with item list, quantity controls, and order summary
- Complete order history with 7-stage parcel tracking timeline
- Wishlist with animated add-to-cart toggle
- In-app notifications
- Profile view and edit with form validation
- Phone OTP verification in both Register and Edit Profile
- Silver frosted collapsible app bar on the home tab
- Floating icon-only bottom navigation

**What is planned:**
- Firebase Authentication (phone + email)
- Firestore database for products, orders, and user data
- Firebase Storage for profile pictures
- Real image picker (`image_picker` package)
- Shared cart and wishlist state across tabs
- Functional product search
- Payment and checkout flow

---

## 2. App Identity

| Field | Value |
|---|---|
| App name | TheBabyHub |
| Flutter package | `babycare` |
| Bundle ID (Android) | `com.example.babycare` |
| Entry point | `lib/main.dart` → `lib/app/app.dart` → `SplashScreen` |
| Primary color | `#2F6FD8` |
| Font | Roboto (Flutter system default) |
| Min Android SDK | 21 |
| Flutter SDK | `^3.13.7` |

---

## 3. Folder Structure

```
TheBabyHub/
│
├── lib/
│   ├── main.dart                        App entry point — runApp(TheBabyCare())
│   │
│   ├── app/
│   │   ├── app.dart                     MaterialApp, debug banner off, theme seed
│   │   └── theme/
│   │       └── app_colors.dart          All brand colors — single source of truth
│   │
│   ├── core/
│   │   └── data/
│   │       ├── products.dart            Product model + 28-product catalogue + filter helpers
│   │       ├── orders.dart              Order, OrderItem, TrackingStage, ParcelInfo + 4 sample orders
│   │       └── profile.dart             UserProfile model + ProfileNotifier (ChangeNotifier)
│   │
│   ├── backend/
│   │   └── firebase/
│   │       ├── auth/                    Empty — ready for auth_service.dart
│   │       ├── firestore/               Empty — ready for product/order/user services
│   │       ├── storage/                 Empty — ready for storage_service.dart
│   │       └── README.md                Full Firebase setup guide + submission checklist
│   │
│   └── features/
│       ├── splash/
│       │   └── splash_screen.dart       Fade + scale animation, Timer to Auth
│       │
│       ├── auth/
│       │   └── auth_screen.dart         Sign In + Register (2-step OTP) in a TabController
│       │
│       ├── appbarnav/
│       │   └── appbar_nav.dart          Silver frosted SliverAppBar — collapses on scroll
│       │
│       ├── bottomnav/
│       │   └── bottom_nav.dart          Floating glass pill, icon-only, 5 tabs
│       │
│       ├── home/
│       │   ├── screen/
│       │   │   └── home_screen.dart     5-tab shell (IndexedStack) + _HomePage content
│       │   └── widgets/
│       │       ├── search_bar_widget.dart
│       │       ├── categories_section.dart
│       │       ├── feature_product.dart      Banner carousel (PageView, 3 slides)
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
│           └── edit_profile_screen.dart   Also exports OtpDialog (used by auth_screen)
│
├── assets/
│   ├── icons/
│   │   ├── logo.png                     App logo — used everywhere as primary image
│   │   └── app_icon.png                 Launcher icon + secondary fallback
│   └── images/
│       └── Ref.jpg                      UI reference image (not shown in app)
│
├── android/
├── ios/
├── README.md                            Quick start and status overview
├── PROJECTDOC.md                        This file
├── TEAM.md                              Team members and institute info
└── pubspec.yaml
```

---

## 4. Navigation Map

```
SplashScreen  (2.2 s)
    └── AuthScreen
            ├── Sign In  → HomeScreen
            └── Register (Step 1: details → Step 2: OTP) → HomeScreen
                                                                │
            ┌───────────────────────────────────────────────────┘
            │
        HomeScreen  (IndexedStack — all tabs stay alive)
            │
            ├── [Tab 0]  _HomePage
            │                └── ProductDetailScreen
            │
            ├── [Tab 1]  CategoriesScreen
            │                └── ProductDetailScreen
            │
            ├── [Tab 2]  CartScreen
            │
            ├── [Tab 3]  OrdersScreen
            │                ├── TrackOrderScreen
            │                │       └── OrderDetailScreen
            │                └── OrderDetailScreen
            │
            └── [Tab 4]  ProfileScreen
                             └── EditProfileScreen
                                     └── OtpDialog (phone verify)

AppbarNav (Home tab only, inside CustomScrollView):
    └── NotificationsScreen  (Navigator.push)

ProfileScreen:
    └── AuthScreen  (Navigator.pushReplacement — sign out)
```

**Navigation method:** `Navigator.push` / `Navigator.pop` with `MaterialPageRoute`. No named routes. No routing package.

**Tab state preservation:** `IndexedStack` keeps all five children alive. Switching tabs does not rebuild them, so scroll positions, cart items, and form state are preserved during a session.

---

## 5. Screens — Current

### Splash Screen
**File:** `features/splash/splash_screen.dart`

Shows the app logo and wordmark with a fade-in and scale-up animation (900 ms, `easeOutBack`). After 2.2 seconds it navigates to `AuthScreen` via `Navigator.pushReplacement`. The `AnimationController` and `Timer` are both disposed on unmount to prevent memory leaks.

---

### Auth Screen
**File:** `features/auth/auth_screen.dart`

A single `Scaffold` with a `TabController` switching between Sign In and Register.

**Sign In tab:** Email field, password field, Forgot password link, Sign In button, Google button. All navigation is local — pressing any button goes to `HomeScreen`. Firebase Auth replaces this later.

**Register tab — two-step OTP flow:**

Step 1 — the user fills in full name, phone number, email address, password, and confirm password, then taps **Send OTP**. Client-side validation runs before the OTP is generated:
- Full name must not be empty
- Phone must be 7–15 digits (after stripping non-digit characters)
- Email must match a basic format regex
- Password must be at least 6 characters
- Confirm password must match

A 6-digit demo OTP is generated from the system clock milliseconds modulo 900000 and shown in a green `SnackBar`. The screen then animates to Step 2 via `AnimatedSwitcher`.

Step 2 — six `_OtpBox` digit inputs laid out in a row. Focus auto-advances on each digit entered and retreats on backspace. A "Verify & Create Account" button checks the entered digits against the generated OTP. A correct match shows a 800 ms loading state then calls `onSubmit` → `HomeScreen`. An incorrect match shows an error `SnackBar` and clears the boxes. A "Back" link returns to Step 1.

**When Firebase is connected:** replace the local OTP generation with `FirebaseAuth.instance.verifyPhoneNumber(...)` and verify with `PhoneAuthCredential`.

---

### Home Screen (Shell)
**File:** `features/home/screen/home_screen.dart`

The app shell. Creates a single `ProfileNotifier` instance in `_HomeScreenState` and disposes it on unmount. Passes the notifier down to `ProfileScreen` by constructor. Uses `extendBody: true` so the floating nav bar visually overlays content without the Scaffold reserving space at the bottom.

---

### Home Tab
**Widget:** `_HomePage` inside `home_screen.dart`

Uses `CustomScrollView` with `BouncingScrollPhysics`. Sliver order:

1. `AppbarNav` — directly as a sliver (not wrapped in `SliverToBoxAdapter`)
2. `SliverToBoxAdapter` containing:
   - `_GreetingSection` — greeting, headline, search bar, quick-tag row
   - `CategoriesSection` — 6 horizontal category circles
   - `FeatureProduct` — banner carousel
   - `PopularPicksSection` — horizontal product scroll
   - `BestSellersSection` — 2-column product grid
   - `SizedBox(height: 110)` — clears the floating nav

**`_GreetingSection`** shows a time-of-day greeting ("Good morning / afternoon / evening 👋"), a two-line bold headline, the `SearchBarWidget`, and a horizontal row of four quick-tag chips: New Arrivals, Best Sellers, On Sale, Organic. The chips are display-only for now.

---

### Categories Screen
**File:** `features/categories/categories_screen.dart`

Horizontal animated filter chips select one of 6 categories. The product list below rebuilds with a `ValueKey` so it scrolls back to the top on category change. Each product row is a `StatefulWidget` with its own wishlist toggle.

**Known gap:** This screen has its own inline `_Category` and `_Product` classes. These should be replaced with `core/data/products.dart` once Firestore is connected.

---

### Product Detail Screen
**File:** `features/product/product_detail_screen.dart`

Receives `name`, `brand`, `price`, `imageUrl`, and `tint` as constructor parameters. Uses `CustomScrollView` + `SliverAppBar(expandedHeight: 320)` for the collapsible image hero. The bottom action bar (qty selector + Add to Cart) is pinned outside the scroll in a `Column` wrapper.

---

### Cart Screen
**File:** `features/cart/cart_screen.dart`

`StatefulWidget`. Item list lives in `_CartScreenState`. Quantity controls update in-place. Checkout button is UI only. Items are lost on app restart (no shared cart state yet).

---

### Orders Screen
**File:** `features/orders/orders_screen.dart`

Reads from `core/data/orders.dart → sampleOrders`. Each card taps to `OrderDetailScreen`. The Track Order button appears for orders with status `shipped`, `outForDelivery`, `confirmed`, `preparing`, or `packed`.

---

### Track Order Screen
**File:** `features/orders/track_order_screen.dart`

Receives a full `Order` object. Shows:
- Status card (current status, subtitle, estimated delivery)
- 7-stage vertical timeline (`Order.timeline`) — completed stages in green, current in primary blue, upcoming in grey
- Parcel info (tracking number, courier, current location, demo notice)
- Delivery address
- Action buttons: View Order Details, Download Invoice (delivered only), Contact Support, Buy Again (delivered only), Continue Shopping, Cancel Order (placed/confirmed only, with confirmation dialog)

---

### Order Detail Screen
**File:** `features/orders/order_detail_screen.dart`

Shows order meta, itemised product list with images and line totals, price summary (subtotal, delivery, discount, total), and a shipping and payment card.

---

### Wishlist Screen
**File:** `features/wishlist/wishlist_screen.dart`

Hardcoded list of 4 items. Each card has an `AnimatedContainer` button that toggles between Add to Cart (primary blue) and Added (success green). Not connected to shared cart or wishlist state.

---

### Notifications Screen
**File:** `features/notifications/notifications_screen.dart`

4 hardcoded notifications. New notifications get a blue-tinted card and a filled primary dot. "Mark all read" is UI only.

---

### Profile Screen
**File:** `features/profile/profile_screen.dart`

Wrapped in `AnimatedBuilder` on `ProfileNotifier` — rebuilds automatically when `notifier.save()` is called. The sign-out button is the last item inside the `SingleChildScrollView`, followed by `SizedBox(height: 100)`. That 100 px gap clears the floating nav bar so the button is always reachable. No `Scaffold.bottomNavigationBar` on this screen — that would conflict with the parent `HomeScreen` Scaffold.

---

### Edit Profile Screen
**File:** `features/profile/edit_profile_screen.dart`

All fields pre-filled from `ProfileNotifier.profile`.

**Fields:** full name (required), username (required), email (required + regex), phone (required + digit count 7–15), date of birth (date picker, optional), gender (dropdown, optional), street address, city, postal code, country (all optional).

**Phone verification:** A "Verify Phone Number" `OutlinedButton` sits below the phone `TextFormField` as a separate widget — not side-by-side. This avoids layout overflow when the validation error text appears under the field. Tapping the button validates the phone field, generates a demo OTP, shows it in a `SnackBar`, and opens `OtpDialog`. On success the button is replaced by a green "Phone number verified" success banner.

**Image picker:** Tapping the avatar opens a bottom sheet (Choose from Gallery / Remove Photo). Gallery currently loads `assets/icons/logo.png` as a demo byte array via `rootBundle.load`. Replace `_loadDemoImage()` with `ImagePicker().pickImage(source: ImageSource.gallery)` after adding `image_picker` to `pubspec.yaml`.

**Save flow:** Validate form → 700 ms simulated delay → `notifier.save(updated)` → success `SnackBar` → `Navigator.pop`.

**`OtpDialog` (public class):** Exported from this file. A `Dialog` widget with 6 `_OtpCell` digit inputs, auto-focus advance/retreat, error message text, Cancel and Verify buttons. Used by both Edit Profile and Register. When Firebase phone auth is connected, pass the `verificationId` and check with `PhoneAuthCredential` instead of the local string comparison.

---

## 6. Screens — Planned

### Search Results
**File:** `features/search/search_screen.dart`
Takes a query string from `SearchBarWidget`. Filters `allProducts` by name and brand. Shows a list of matching `Product` items with the same row-card style as the Categories screen.

### Payment
**File:** `features/payment/payment_screen.dart`
Delivery address selection, payment method picker (JazzCash, Easypaisa, Card, COD), place order button. Leads to Order Confirmation.

### Order Confirmation
**File:** `features/orders/order_confirmation_screen.dart`
Success state after checkout. Shows order ID and estimated delivery. Routes back to Home or Orders tab.

### Product Reviews
**File:** `features/product/product_reviews_screen.dart`
Full review list for a product. Submit review form for authenticated users. Data from Firestore subcollection `products/{id}/reviews`.

### Address Book
**File:** `features/profile/address_book_screen.dart`
Multiple saved addresses. Set default address used at checkout.

### Payment Methods
**File:** `features/profile/payment_methods_screen.dart`
Add, edit, and remove saved payment methods.

### Help & Support
**File:** `features/profile/support_screen.dart`
FAQ accordion and a contact form or live chat link.

### Onboarding (optional)
**File:** `features/onboarding/onboarding_screen.dart`
3-slide introduction shown on first launch only. `shared_preferences` stores the "seen" flag.

---

## 7. Data Models

### Product — `core/data/products.dart`

```dart
class Product {
  final String id;           // 'p001' … 'p028'
  final String name;
  final String brand;
  final String category;     // matches Category.* constants
  final String size;         // '200 ml', '0–3 months', etc.
  final String description;
  final int price;           // PKR — integer, no floating point
  final int? originalPrice;  // non-null means active discount
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isAvailable;
  final Color cardBg;        // UI only — not in Firestore
}
```

Computed helpers: `formattedPrice`, `formattedOriginal`, `discountPercent`, `discountLabel`
Catalogue: 28 products across 7 categories
Filter helpers: `byCategory(String)`, `bestSellers`, `popularPicks`, `discounted`

---

### OrderItem — `core/data/orders.dart`

```dart
class OrderItem {
  final String productId;
  final String name;
  final String brand;
  final String size;
  final int unitPrice;    // PKR
  final int qty;
  final String imageUrl;
  final Color cardBg;     // UI only
}
// Computed: lineTotal, formattedUnitPrice, formattedLineTotal
```

---

### Order — `core/data/orders.dart`

```dart
class Order {
  final String id;              // '#TBH-10234'
  final String date;
  final OrderStatus status;     // enum with 8 values
  final String address;
  final String city;
  final String paymentMethod;
  final bool isPaid;
  final int deliveryCharge;     // PKR, 0 = free
  final int discount;           // PKR, 0 = none
  final List<OrderItem> items;
  final ParcelInfo parcel;
}
// Computed: subtotal, total, formattedSubtotal/Delivery/Discount/Total, itemCount, timeline
```

`Order.timeline` returns `List<TrackingStage>`. Each stage has a title, description, icon, optional timestamp string, and `StageState` (completed / current / upcoming).

`OrderStatus` extension provides `.displayLabel`, `.color`, and `.icon` for every value so the UI never needs to switch on the enum itself.

4 sample orders: delivered (JazzCash), shipped (COD), delivered (Easypaisa), cancelled.

---

### UserProfile — `core/data/profile.dart`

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
  final List<int>? imageBytes;       // locally picked — UI only
  final String? networkImageUrl;     // Firestore stores a Storage download URL here
}
```

`copyWith` supports `clearImageBytes` and `clearNetworkImageUrl` boolean flags.

---

### ProfileNotifier — `core/data/profile.dart`

```dart
class ProfileNotifier extends ChangeNotifier {
  UserProfile get profile;
  void save(UserProfile updated);    // replaces profile, calls notifyListeners()
  void removeProfilePicture();       // clears both image fields, notifies
}
```

Created once in `_HomeScreenState`, passed by constructor to `ProfileScreen` and `EditProfileScreen`. No global state, no `InheritedWidget`, no packages beyond the Flutter SDK.

---

## 8. State Management

Plain Flutter only — no Riverpod, Provider, Bloc, GetX, or any external package.

| Screen / widget | State mechanism | Why |
|---|---|---|
| `HomeScreen` | `StatefulWidget` | Owns tab index and `ProfileNotifier` |
| `_RegisterForm` | `StatefulWidget` | OTP step flag, controllers, loading state |
| `CategoriesScreen` | `StatefulWidget` | Selected category index |
| `CartScreen` | `StatefulWidget` | Mutable item list and quantities |
| `ProductDetailScreen` | `StatefulWidget` | Qty, size/variant selection, wishlist toggle |
| `_WishCard` | `StatefulWidget` | In-cart toggle |
| `EditProfileScreen` | `StatefulWidget` | Form controllers, image bytes, phone verified, saving flag |
| `OtpDialog` | `StatefulWidget` | OTP cells, error message, loading state |
| `ProfileScreen` | `AnimatedBuilder` on `ProfileNotifier` | Auto-rebuilds on `notifier.save()` |

**When Firebase is added:** keep `ProfileNotifier` as-is, add `CartNotifier` and `WishlistNotifier` using the same pattern. Use `StreamBuilder` on Firestore streams for Orders.

---

## 9. Color System

**Single file:** `lib/app/theme/app_colors.dart`

**Rule:** Feature files must never hardcode `Color(0xFF...)`. Use `AppColors.*` for everything. The one documented exception is `Color(0xFF1E3A5F)` in `feature_product.dart` (banner 3 background — a one-off deep navy tone in the same family as `profileHeader`).

Category tint colors (`catClothing`, `catFeeding`, `catToys`, `catCare`, `catNursery`, `catGear`) are intentionally desaturated so the product image remains the focal point. They are used only as `Container` background colors behind product images.

---

## 10. Assets and Icon Rules

| Path | Used in |
|---|---|
| `assets/icons/logo.png` | Splash, Auth hero, App bar logo, avatar placeholder |
| `assets/icons/app_icon.png` | Launcher icon, secondary error fallback for logo |
| `assets/images/Ref.jpg` | UI design reference — not rendered in the app |

**Icon fallback rule:** Every `Image.asset('assets/icons/logo.png')` has an `errorBuilder` that loads `app_icon.png`. Every `Image.network(...)` has an `errorBuilder` that loads `logo.png`. This means the app never shows a broken image or a drawn `Icons.*` icon where a real image belongs.

**No self-drawn icons as logo substitutes.** `Icons.child_care_rounded`, `Icons.person_rounded`, and similar icons are not used as logo placeholders — only as functional UI icons in buttons, chips, and form fields.

---

## 11. Bottom Navigation

**File:** `features/bottomnav/bottom_nav.dart`
**Public widget:** `BottomNav`

Usage:
```dart
bottomNavigationBar: BottomNav(
  currentIndex: _tab,
  onTap: (i) => setState(() => _tab = i),
),
```

A floating glass pill. `BackdropFilter(ImageFilter.blur(24, 24))` blurs the content behind it. Surface color at 92% opacity. Two-layer `BoxShadow` (10% and 4% navy) for quiet elevation. `ClipRRect(borderRadius: 32)` clips the blur to the pill shape.

Each item is an `Expanded` `GestureDetector` containing an `AnimatedContainer` (220 ms, `easeInOut`). Active: 46×46 px, border radius 16, filled primary blue, filled icon variant in white. Inactive: transparent, outlined icon in `secondaryText`. No labels.

Positioned with `Padding(EdgeInsets.fromLTRB(16, 0, 16, bottomPadding + 8))` read from `MediaQuery.padding.bottom`. `extendBody: true` on the parent `Scaffold` lets the bar visually float over content without the Scaffold reserving dead space.

Tabs: Home · Categories · Cart · Orders · Profile

---

## 12. Top App Bar

**File:** `features/appbarnav/appbar_nav.dart`
**Public widget:** `AppbarNav`

A `SliverAppBar` (`pinned: true`, `expandedHeight: 80`, `toolbarHeight: 56`). Used as the **first sliver** in `_HomePage`'s `CustomScrollView` — it must not be wrapped in `SliverToBoxAdapter`.

`flexibleSpace` is `_SilverFlexibleSpace`, which uses `LayoutBuilder` to compute collapse progress (0 = fully expanded, 1 = fully collapsed):

```
collapseProgress = ((expandedHeight - currentHeight) / (expandedHeight - collapsedHeight)).clamp(0, 1)
```

That single value drives:
- `Color.lerp` from cool-grey tint (`#F8F9FB` at 92% opacity) → near-white (`#FFFFFF` at 96% opacity)
- `BoxShadow` opacity: `0.06 × collapseProgress` (no shadow when expanded, subtle when pinned)
- Top padding: `8 + 8 × (1 − collapseProgress)` (extra breathing room when expanded)

`BackdropFilter(ImageFilter.blur(20, 20))` gives the frosted silver effect. `ClipRect` constrains the blur to the bar bounds.

Content: logo asset → wordmark (RichText) → `Spacer` → notification bell → user avatar.

---

## 13. OTP Verification System

The app has a single shared `OtpDialog` class (public, exported from `edit_profile_screen.dart`) used in two places.

### Register (auth_screen.dart)

`_RegisterForm` is a `StatefulWidget` with two build methods: `_buildDetailsStep()` and `_buildOtpStep()`. An `AnimatedSwitcher` fades between them. `_otpSent` bool controls which is shown.

Flow:
1. `_validate()` checks all five fields before generating the OTP.
2. OTP is `(100000 + millisecondsSinceEpoch % 900000).toString()` — always 6 digits.
3. OTP is shown in a `SnackBar` for the demo. In production, delete this line and use Firebase.
4. `_buildOtpStep()` shows 6 `_OtpBox` widgets, a Verify button, Resend link, and Back link.
5. `_verifyOtp()` compares the entered digits to `_sentOtp`.

### Edit Profile (edit_profile_screen.dart)

`_verifyPhone()` validates the phone field, generates an OTP the same way, shows it in a `SnackBar`, then opens `OtpDialog` via `showDialog`. On `verified == true`, `_phoneVerified` is set to `true` which replaces the Verify button with a success banner.

### OtpDialog widget

```dart
class OtpDialog extends StatefulWidget {
  final String title;
  final String subtitle;
  final String expectedOtp;   // replace with verificationId for Firebase
}
```

6 `_OtpCell` widgets auto-advance and auto-retreat focus. Wrong code clears all boxes and shows an error. Correct code shows a 500 ms loading spinner then `Navigator.pop(context, true)`.

**Firebase replacement path:** pass `verificationId` from `verifyPhoneNumber` callback, remove `expectedOtp`, and in `_verify()` create `PhoneAuthCredential(verificationId: ..., smsCode: entered)` and call `FirebaseAuth.instance.signInWithCredential(...)`.

---

## 14. Dependencies

**Current `pubspec.yaml`:**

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

No third-party runtime packages. Everything uses the Flutter SDK.

**Add when Firebase is connected:**

```yaml
firebase_core: ^3.0.0
firebase_auth: ^5.0.0
cloud_firestore: ^5.0.0
firebase_storage: ^12.0.0
image_picker: ^2.1.0        # real gallery access in Edit Profile
shared_preferences: ^2.2.0  # onboarding seen flag
```

Check pub.dev for the latest stable versions before adding.

---

## 15. Firebase Integration Plan

Folder structure at `lib/backend/firebase/`. Full step-by-step guide in `lib/backend/firebase/README.md`.

**Service file locations:**

| Service | File to create |
|---|---|
| Phone + email sign-in | `lib/backend/firebase/auth/auth_service.dart` |
| User profile CRUD | `lib/backend/firebase/firestore/user_service.dart` |
| Products catalogue | `lib/backend/firebase/firestore/product_service.dart` |
| Orders read/write | `lib/backend/firebase/firestore/order_service.dart` |
| Profile picture upload | `lib/backend/firebase/storage/storage_service.dart` |

**ProfileNotifier integration (no changes to UI files needed):**
1. Load user document from Firestore in `initState` or `ProfileNotifier` constructor and call `save()`.
2. In `ProfileNotifier.save()`, write the document to Firestore.
3. If `imageBytes != null`, upload to Storage first, store the URL in the document, clear `imageBytes`.

**OtpDialog integration:**
- Remove `expectedOtp` parameter.
- In `_verify()`, create `PhoneAuthCredential` and call `FirebaseAuth.signInWithCredential`.
- In `_RegisterForm._sendOtp()`, call `FirebaseAuth.verifyPhoneNumber` and store the `verificationId`.

**Cart and Wishlist:**
- Create `CartNotifier` and `WishlistNotifier` using the same `ChangeNotifier` pattern as `ProfileNotifier`.
- Create them in `HomeScreen` and pass by constructor to the relevant tabs.

---

## 16. Known Limitations

| Item | Description | Fix when |
|---|---|---|
| Image picker is demo | `_loadDemoImage()` loads the app logo instead of the gallery | `image_picker` package added |
| OTP is local | OTP is generated and checked on-device, not sent via SMS | Firebase Auth connected |
| No persistence | Cart, wishlist, and profile edits reset on app restart | Firebase connected |
| Orders sample only | `sampleOrders` is a static list | Firestore order service added |

---

## 17. Build and Run

```bash
# Install dependencies
flutter pub get

# Run debug build
flutter run

# Run on Chrome
flutter run -d chrome

# Check for lint and type errors (should report zero issues)
flutter analyze

# Run widget and unit tests
flutter test

# Clean build output
flutter clean

# Release APK (single file)
flutter build apk --release
# Location: build/app/outputs/flutter-apk/app-release.apk

# Release APK split by CPU arch (smaller download size)
flutter build apk --release --split-per-abi
# Use app-arm64-v8a-release.apk for most modern Android devices
```

---

## 18. Submission Checklist

Follow your institute's actual submission instructions. This list covers standard Flutter project preparation steps.

- [x] `flutter analyze` — zero issues
- [x] Functional search (name, brand, category, description, sale filter)
- [x] Add-to-cart wired on all product cards (BestSellers, PopularPicks, Categories, ProductDetail)
- [x] Cart + wishlist shared via AppState across all tabs
- [x] Quick-tag chips navigate to SearchScreen with correct query
- [x] Notifications mark-as-read per card and mark-all-read
- [x] Profile → Payment Methods screen
- [x] Profile → Help & Support screen with FAQ accordion
- [x] Profile → Notifications screen
- [x] Profile → Privacy & Security bottom sheet with toggles
- [x] Wishlist pre-loaded with 4 items on first launch
- [x] API products merged with local catalogue (local shown first)
- [x] Test all five nav tabs on a physical device or emulator
- [x] Test Register OTP flow — enter details, receive demo code, verify
- [x] Test Edit Profile phone verify — tap Verify, enter OTP, see success banner
- [x] Test Track Order timeline — use order #TBH-10198 (shipped status)
- [x] Test Edit Profile save — changes appear immediately on Profile screen
- [x] Test sign-out — returns to Auth screen
- [ ] `flutter build apk --release` — build succeeds
- [ ] Install the release APK on an Android device and smoke-test all screens
- [ ] `flutter clean` — remove build artifacts before archiving source
- [ ] `README.md`, `PROJECTDOC.md`, and `TEAM.md` are present and up to date
- [ ] `TEAM.md` is filled in with actual names, IDs, and contact details

---

## 19. Firebase Integration Guide

This section explains exactly which files to edit and what to replace to connect TheBabyHub to Firebase.

### Step 1 — Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### Step 2 — Configure your Firebase project

```bash
flutterfire configure
```

Choose your Firebase project. This writes `lib/firebase_options.dart`.

### Step 3 — Add packages to `pubspec.yaml`

```yaml
dependencies:
  firebase_core: ^3.0.0
  firebase_auth: ^5.0.0
  cloud_firestore: ^5.0.0
  firebase_storage: ^12.0.0
  firebase_messaging: ^15.0.0
```

Run `flutter pub get` after adding.

### Step 4 — Initialize in `lib/main.dart`

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TheBabyCare());
}
```

### Step 5 — Replace ProfileNotifier with Firestore (`lib/core/data/profile.dart`)

In `ProfileNotifier`, load the user document on construction:

```dart
ProfileNotifier() {
  FirebaseFirestore.instance
      .collection('users')
      .doc(FirebaseAuth.instance.currentUser?.uid)
      .get()
      .then((doc) {
    if (doc.exists) save(UserProfile.fromMap(doc.data()!));
  });
}
```

In `save()`, write back to Firestore:

```dart
void save(UserProfile updated) {
  _profile = updated;
  notifyListeners();
  FirebaseFirestore.instance
      .collection('users')
      .doc(FirebaseAuth.instance.currentUser?.uid)
      .set(updated.toMap(), SetOptions(merge: true));
}
```

### Step 6 — Replace OTP dialog with Firebase phone auth (`lib/features/auth/auth_screen.dart`)

In `_sendOtp()`, replace local OTP generation:

```dart
await FirebaseAuth.instance.verifyPhoneNumber(
  phoneNumber: '+92$_phone',
  verificationCompleted: (cred) async {
    await FirebaseAuth.instance.signInWithCredential(cred);
  },
  verificationFailed: (e) => _showError(e.message ?? 'Verification failed'),
  codeSent: (verificationId, _) {
    setState(() { _verificationId = verificationId; _otpSent = true; });
  },
  codeAutoRetrievalTimeout: (_) {},
);
```

In `OtpDialog._verify()`, replace the string comparison:

```dart
final cred = PhoneAuthProvider.credential(
  verificationId: widget.verificationId,
  smsCode: entered,
);
await FirebaseAuth.instance.signInWithCredential(cred);
Navigator.pop(context, true);
```

### Step 7 — Add CartNotifier and WishlistNotifier persistence

Create `lib/core/data/app_state.dart` extensions — keep the existing in-memory `AppState` and add Firestore sync:

```dart
void addToCart(Product product, {int qty = 1}) {
  // existing in-memory logic ...
  _syncCartToFirestore();
}

void _syncCartToFirestore() {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return;
  FirebaseFirestore.instance.collection('users').doc(uid)
      .update({'cart': cartItems.map((i) => {'id': i.product.id, 'qty': i.qty}).toList()});
}
```

### Firestore schema

```
users/{uid}
  name: string
  phone: string
  email: string
  profilePic: string   // Storage download URL

products/{id}
  name, brand, category, size, description,
  price, originalPrice, rating, reviewCount,
  imageUrl, isAvailable

orders/{orderId}
  userId: string
  items: array of {productId, name, brand, qty, unitPrice}
  total: number
  status: string
  createdAt: timestamp
```

### Storage rules for profile pictures

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /users/{uid}/profile.jpg {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == uid && request.resource.size < 2 * 1024 * 1024;
    }
  }
}
```

### FCM setup for push notifications

1. Add `firebase_messaging` to `pubspec.yaml` (see Step 3).
2. In `main.dart`, after `Firebase.initializeApp`, request permission and get the FCM token:

```dart
final messaging = FirebaseMessaging.instance;
await messaging.requestPermission();
final token = await messaging.getToken();
// Save token to users/{uid}/fcmToken in Firestore
```

3. Listen for foreground messages:

```dart
FirebaseMessaging.onMessage.listen((message) {
  // Show a local notification or update app state
});
```

---

*TheBabyHub — Project Document — updated with Firebase guide and all UI complete*
