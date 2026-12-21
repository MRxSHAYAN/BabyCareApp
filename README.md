# TheBabyHub

A Flutter e-commerce app for baby and infant products — built as an Aptech eProject.

---

## What the app does

TheBabyHub lets parents and caregivers browse baby products by category, view full product details, manage a wishlist and cart, track orders through a 7-stage timeline, and manage their profile. The app is fully UI-complete with realistic dummy data. Firebase backend integration is planned and documented but not yet connected.

---

## Screens

| Screen | File | Notes |
|---|---|---|
| Splash | `features/splash/splash_screen.dart` | Animated logo, auto-navigates to Auth after 2.2 s |
| Auth — Sign In | `features/auth/auth_screen.dart` | Email + password, Google button (UI only) |
| Auth — Register | `features/auth/auth_screen.dart` | Two-step flow: details → phone OTP verification |
| Home | `features/home/screen/home_screen.dart` | Greeting, search, quick-tags, categories, carousel, grids |
| Categories | `features/categories/categories_screen.dart` | Filter chips, horizontal product rows |
| Product Detail | `features/product/product_detail_screen.dart` | Hero image, size/variant chips, qty, add to cart |
| Cart | `features/cart/cart_screen.dart` | Item list, qty controls, order summary, checkout |
| Orders | `features/orders/orders_screen.dart` | Order history with status badges |
| Track Order | `features/orders/track_order_screen.dart` | 7-stage timeline, parcel info, order actions |
| Order Details | `features/orders/order_detail_screen.dart` | Items, price summary, shipping, payment |
| Wishlist | `features/wishlist/wishlist_screen.dart` | Saved items, animated add-to-cart toggle |
| Notifications | `features/notifications/notifications_screen.dart` | Order and promo alerts |
| Profile | `features/profile/profile_screen.dart` | Stats, menu, sign-out (always visible) |
| Edit Profile | `features/profile/edit_profile_screen.dart` | Full form, image picker, phone OTP verification |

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
│   └── data/
│       ├── products.dart            Product model + 28-product catalogue
│       ├── orders.dart              Order, OrderItem, TrackingStage, ParcelInfo + 4 sample orders
│       └── profile.dart             UserProfile model + ProfileNotifier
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
    ├── bottomnav/                   Floating glass pill bottom nav
    ├── home/
    │   ├── screen/
    │   └── widgets/                 search_bar, categories, feature_product, picks, sellers
    ├── categories/
    ├── product/
    ├── cart/
    ├── orders/                      orders, track_order, order_detail
    ├── wishlist/
    ├── notifications/
    └── profile/                     profile, edit_profile (OtpDialog lives here)

assets/
├── icons/
│   ├── logo.png                     App logo — splash, app bar, auth, avatar fallback
│   └── app_icon.png                 Launcher icon + secondary fallback
└── images/
    └── Ref.jpg                      UI reference image (not shown in app)
```

---

## Color palette

Defined entirely in `lib/app/theme/app_colors.dart`. Never use a raw `Color(0xFF...)` in a feature file.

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

## Firebase integration

Not connected yet. Folder structure is prepared at `lib/backend/firebase/`. Full step-by-step guide (FlutterFire CLI, packages, initialization, Auth, Firestore, Storage) is in `lib/backend/firebase/README.md`.

---

## Project status

| Area | Status |
|---|---|
| Splash screen | Done |
| Auth — Sign In UI | Done |
| Auth — Register with phone OTP | Done |
| Home — greeting, search, quick-tags | Done |
| Home — categories, carousel, product grids | Done |
| Categories screen | Done |
| Product detail | Done |
| Cart | Done |
| Orders — history, track, detail | Done |
| Wishlist | Done |
| Notifications | Done |
| Profile — stats, menu, sign-out | Done |
| Edit Profile — form, OTP phone verify | Done |
| Silver frosted SliverAppBar | Done |
| Floating glass bottom nav (icon-only) | Done |
| Firebase Auth | Planned |
| Firestore — products, orders, users | Planned |
| Firebase Storage — profile images | Planned |
| Real image picker (`image_picker`) | Planned |
| Shared cart and wishlist state | Planned |
| Functional search | Planned |
| Payment and checkout | Planned |

---

## Commit history

| Commit | Description |
|---|---|
| `486c7cc` | fix: sign-out visibility, OTP flows, silver app bar, home greeting |
| `b878925` | feat: complete frontend + add backend folder structure |
| `ad548a0` | Project UI complete (almost) |
| `8e87704` | docs: add project README and TEAM details template |
| `a114493` | feat: add auth, profile, notifications, complete all screens UI |

---

## Documents

| File | Contents |
|---|---|
| `README.md` | This file — quick start, structure, status |
| `PROJECTDOC.md` | Full project document — every screen, navigation, models, plans |
| `TEAM.md` | Team members and institute details |
| `lib/backend/firebase/README.md` | Firebase setup guide + APK submission checklist |

---

*TheBabyHub — Aptech eProject — Flutter & Dart*
