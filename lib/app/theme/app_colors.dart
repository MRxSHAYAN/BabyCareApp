import 'package:flutter/material.dart';

 /// Single source of truth for TheBabyHub brand colors.
class AppColors {
  AppColors._();

  // ── Brand ──────────────────────────────────────────────────────────────────
  static const Color primary     = Color(0xFF3478F6); // rich blue
  static const Color primaryLight = Color(0xFFDCEBFF); // soft blue tint
  static const Color primaryDark  = Color(0xFF1A5DA8); // deep blue

  // ── Accent (used sparingly for futuristic highlights) ───────────────────────
  static const Color accent       = Color(0xFF6C63FF); // violet-indigo
  static const Color accentLight  = Color(0xFFEEECFF); // very soft violet

  // ── Background & Surface ──────────────────────────────────────────────────
  static const Color background   = Color(0xFFF7F9FC);
  static const Color surface      = Color(0xFFFFFFFF);
  static const Color surfaceAlt   = Color(0xFFF0F4FF); // blue-tinted off-white

  // ── Text ──────────────────────────────────────────────────────────────────
  static const Color text          = Color(0xFF172033);
  static const Color secondaryText = Color(0xFF64748B);
  static const Color hintText      = Color(0xFFB0BAC9);

  // ── Border & Divider ──────────────────────────────────────────────────────
  static const Color border   = Color(0xFFE2E8F0);
  static const Color divider  = Color(0xFFF1F5F9);

  // ── Status ────────────────────────────────────────────────────────────────
  static const Color success  = Color(0xFF16A34A);
  static const Color error    = Color(0xFFE11D48);
  static const Color warning  = Color(0xFFF59E0B);

  // ── Product UI ────────────────────────────────────────────────────────────
  static const Color rating   = Color(0xFFFFB800);
  static const Color discount = Color(0xFFE11D48);

  // ── Category tints ────────────────────────────────────────────────────────
  static const Color catClothing  = Color(0xFFDCEBFF);
  static const Color catFeeding   = Color(0xFFD1FAE5);
  static const Color catToys      = Color(0xFFFFF3CD);
  static const Color catCare      = Color(0xFFFFE4E6);
  static const Color catNursery   = Color(0xFFEDE9FE);
  static const Color catGear      = Color(0xFFE0F2FE);
}
