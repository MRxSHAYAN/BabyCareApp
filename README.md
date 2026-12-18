# BabyCare 🍼

A Flutter mobile application for shopping baby care products — built as an Aptech eProject.

---

## Overview

BabyCare is a clean, user-friendly e-commerce app focused on baby and infant products. Parents and caregivers can browse products by category, view details, manage a wishlist and cart, track orders, and manage their profile — all from one place.

The app is UI-complete, built with Flutter and Dart, using online images and dummy data. No backend is connected yet.

---

## Screens

| Screen | Description |
|---|---|
| Splash | Animated logo on launch |
| Login / Register | Tab-based auth with Google sign-in UI |
| Home | Search, categories, banner carousel, best sellers grid |
| Product Detail | Image, rating, size & variant chips, qty control, add to cart |
| Wishlist | Saved products grid |
| Cart | Item list with qty controls, order summary, checkout |
| Orders | Order history with status badges |
| Notifications | Alerts for orders, offers, and stock updates |
| Profile | User info, stats, account settings, sign out |

---

## Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **Images:** Pexels CDN (online, no CORS)
- **State:** `StatefulWidget` — simple, no extra packages
- **Navigation:** Flutter `Navigator` push/pop

---

## Project Structure

```
lib/
├── main.dart
├── app/
│   ├── app.dart
│   └── theme/
│       └── app_colors.dart
└── features/
    ├── splash/
    │   └── splash_screen.dart
    ├── auth/
    │   └── auth_screen.dart
    ├── appbarnav/
    │   └── appbar_nav.dart
    ├── home/
    │   ├── screen/
    │   │   └── home_screen.dart
    │   └── widgets/
    │       ├── search_bar_widget.dart
    │       ├── categories_section.dart
    │       ├── feature_product.dart
    │       └── best_sellers_section.dart
    ├── product/
    │   └── product_detail_screen.dart
    ├── wishlist/
    │   └── wishlist_screen.dart
    ├── cart/
    │   └── cart_screen.dart
    ├── orders/
    │   └── orders_screen.dart
    ├── notifications/
    │   └── notifications_screen.dart
    └── profile/
        └── profile_screen.dart
```

---

## UI Style

- **Background:** `#F4F6FA`
- **Cards:** `#FFFFFF`
- **Primary Blue:** `#568BC6`
- **Soft Blue:** `#B8D4F5`
- **Primary Text:** `#1A1D1F`
- **Secondary Text:** `#8A929E`
- Corner radius: `16–28px` on cards and buttons
- Floating bottom nav bar with animated active tab

---

## Getting Started

**Requirements**
- Flutter SDK `^3.13.7`
- Dart SDK
- Chrome / Android emulator / physical device

**Run the app**

```bash
git clone https://github.com/MRxSHAYAN/BabyCareApp.git
cd BabyCareApp
flutter pub get
flutter run
```

**Run on Chrome**

```bash
flutter run -d chrome
```

---

## Project Status

| Area | Status |
|---|---|
| Splash screen | ✅ Done |
| Auth UI | ✅ Done |
| Home page | ✅ Done |
| Product detail | ✅ Done |
| Wishlist | ✅ Done |
| Cart | ✅ Done |
| Orders | ✅ Done |
| Notifications | ✅ Done |
| Profile | ✅ Done |
| Backend / Firebase | 🔲 Planned |

---

## Team

<!-- Add your team details below -->

| Name | Role | Contact |
|---|---|---|
| | | |
| | | |
| | | |

---

*Built with Flutter & Dart — Aptech eProject*
