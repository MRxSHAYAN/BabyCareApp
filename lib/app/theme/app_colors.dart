import 'package:flutter/material.dart';

/// Single source of truth for TheBabyHub brand colors.
class AppColors {
  AppColors._();

  // ── Brand blue ────────────────────────────────────────────────────────────
  static const Color primary      = Color(0xFF2F6FD8); // main CTA blue
  static const Color primaryLight = Color(0xFFE8F0FE); // blue tint for chips / badges
  static const Color primaryDark  = Color(0xFF1A4EA6); // deep blue for pressed states

  // ── Backgrounds & Surfaces ────────────────────────────────────────────────
  // Rule: screens are background, cards are surface, nothing else gets tinted.
  static const Color background   = Color(0xFFF5F6F8); // cool off-white
  static const Color surface      = Color(0xFFFFFFFF); // pure white cards
  static const Color surfaceWarm  = Color(0xFFF9F9F9); // very subtle warm fill

  // ── Text ──────────────────────────────────────────────────────────────────
  static const Color text          = Color(0xFF16213E); // near-black navy
  static const Color secondaryText = Color(0xFF6B7280); // mid grey
  static const Color hintText      = Color(0xFFADB5BD); // light placeholder

  // ── Borders & Dividers ────────────────────────────────────────────────────
  static const Color border   = Color(0xFFE4E7EC); // subtle card border
  static const Color divider  = Color(0xFFF1F3F5); // even lighter inside-card rule

  // ── Status ────────────────────────────────────────────────────────────────
  static const Color success     = Color(0xFF16A34A);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color error       = Color(0xFFDC2626);
  static const Color errorLight  = Color(0xFFFEE2E2);
  static const Color warning     = Color(0xFFD97706);
  static const Color warningLight = Color(0xFFFEF3C7);

  // ── Product UI ────────────────────────────────────────────────────────────
  static const Color rating   = Color(0xFFF59E0B); // amber star
  static const Color discount = Color(0xFFDC2626); // sale badge

  // ── Category image tints ──────────────────────────────────────────────────
  // These are image card backgrounds — deliberately desaturated so the
  // product image is the visual focus, not the background colour.
  static const Color catClothing  = Color(0xFFEBF0FB); // soft blue-grey
  static const Color catFeeding   = Color(0xFFE9F5EE); // soft sage
  static const Color catToys      = Color(0xFFFEF7E6); // warm cream
  static const Color catCare      = Color(0xFFFDF0F0); // blush white
  static const Color catNursery   = Color(0xFFF0EEF8); // lavender grey
  static const Color catGear      = Color(0xFFE6F4FB); // ice blue

  // ── Profile header ────────────────────────────────────────────────────────
  // Dark navy so the header doesn't compete with every blue element on screen.
  static const Color profileHeader = Color(0xFF16213E); // same as text

  // ── Notification new-card tint ────────────────────────────────────────────
  static const Color notifNew = Color(0xFFF0F5FF); // barely-there blue wash
}
