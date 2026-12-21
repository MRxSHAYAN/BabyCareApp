# TheBabyHub

A Flutter e-commerce app for baby and infant products — built as an Aptech eProject.

---

## What the app does

TheBabyHub lets parents and caregivers browse baby products by category, view product details, manage a wishlist and cart, track orders, and edit their profile. The app is fully UI-complete with realistic dummy data. Firebase backend integration is planned and documented but not yet connected.

---

## Screens

| Screen | File | Notes |
|---|---|---|
| Splash | `features/splash/splash_screen.dart` | Animated logo, auto-navigates to Auth |
| Login / Register | `features/auth/auth_screen.dart` | Tab-based, Google sign-in UI only |
| Home | `features/home/screen/home_screen.dart` | Search, categories, banner carousel, product grids |
| Categories | `features/categories/categories_screen.dart` | Filter chips, horizontal product rows |
| Product Detail | `features/product/product_detail_screen.dart` | Image hero, size/variant chips, qty, add to cart |
| Cart | `features/cart/cart_screen.dart` | Item list, qty controls, order summary |
| Orders | `features/orders/orders_screen.dart` | Order history, status badges, track button |
| Track Order | `features/orders/track_order_screen.dart` | 7-stage timeline, parcel info, actions |
| Order Details | `features/orders/order_detail_screen.dart` | Items, price summary, shipping, payment |
| Wishlist | `features/wishlist/wishlist_screen.dart` | Saved items, add-to-cart toggle |
| Notifications | `features/notifications/notifications_screen.dart` | Order and promo alerts |
| Profile | `features/profile/profile_screen.dart` | Stats, menu, sign out |
| Edit Profile | `features/profile/edit_profile_screen.dart` | Form, image picker, phone OTP verification, save |
| OTP Dialog | inside `edit_profile_screen.dart` → `OtpDialog` | Shared 6-box OTP dialog used by Register and Edit Profile |

---

## Project structure

```
lib/
├── main.dart                        Entry point
├── app/
│   ├── app.dart                     MaterialApp setup
│   └── theme/
│       └── app_colors.dart          All brand colors — single source of truth
├── core/
│   └── data/
│       ├── products.dart            Product model + full catalogue (28 products)
│       ├── orders.dart              Order model, tracking stages, 4 sample orders
│       └── profile.dart             UserProfile model + ProfileNotifier
└── features/
    ├── splash/
    ├── auth/
    ├── appbarnav/                   Top app bar widget
    ├── bottomnav/                   Floating bottom nav widget
    ├── home/
    │   ├── screen/
    │   └── widgets/
    ├── categories/
    ├── product/
    ├── cart/
    ├── orders/
    ├── wishlist/
    ├── notifications/
    └── profile/

assets/
├── icons/
│   ├── logo.png                     App logo — used in splash, app bar, auth
│   └── app_icon.png                 Launcher icon
└── images/
    └── Ref.jpg                      UI reference image
```

---

## Color palette

Defined in `lib/app/theme/app_colors.dart`. Never hardcode colors in feature files.

| Name | Hex | Used for |
|---|---|---|
| `primary` | `#2F6FD8` | Buttons, active states, links |
| `primaryLight` | `#E8F0FE` | Chips, badges, tint backgrounds |
| `primaryDark` | `#1A4EA6` | Pressed states, deep accents |
| `background` | `#F5F6F8` | Screen backgrounds |
| `surface` | `#FFFFFF` | Cards, bottom sheets |
| `text` | `#16213E` | All primary text |
| `secondaryText` | `#6B7280` | Captions, subtitles |
| `hintText` | `#ADB5BD` | Placeholders, timestamps |
| `border` | `#E4E7EC` | Card and input borders |
| `success` | `#16A34A` | Delivered, in-stock |
| `error` | `#DC2626` | Cancelled, destructive actions |
| `warning` | `#D97706` | Out for delivery, pending |
| `rating` | `#F59E0B` | Star ratings |

---

## Tech stack

| Item | Choice |
|---|---|
| Framework | Flutter |
| Language | Dart |
| State management | `StatefulWidget` + `ChangeNotifier` — no extra packages |
| Navigation | `Navigator.push` / `Navigator.pop` |
| Images | Pexels CDN (network) + local assets |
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
# Web (Chrome)
flutter run -d chrome

# Release APK
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## Firebase integration

Firebase is not connected yet. The folder structure is prepared at `lib/backend/firebase/` and a step-by-step connection guide is in `lib/backend/firebase/README.md`.

---

## Project status

| Area | Status |
|---|---|
| Splash, Auth UI | Done |
| Home, Categories, Product Detail | Done |
| Cart, Wishlist | Done |
| Orders, Track Order, Order Detail | Done |
| Notifications | Done |
| Profile, Edit Profile | Done |
| Bottom nav (floating, icon-only) | Done |
| Silver frosted SliverAppBar | Done |
| Register OTP phone verification | Done |
| Edit Profile phone OTP verification | Done |
| Sign-out button always visible | Done |
| Firebase / backend | Planned |
| Real image picker | Planned (`image_picker` package) |
| Real cart & wishlist state | Planned |
| Real search | Planned |

---

## Documents

| File | Contents |
|---|---|
| `README.md` | This file — quick start and overview |
| `PROJECTDOC.md` | Full project document — screens, navigation, data models, future work |
| `TEAM.md` | Team members and institute details |
| `lib/backend/firebase/README.md` | Firebase setup guide + submission checklist |

---

*TheBabyHub — Aptech eProject — Flutter & Dart*
