import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

// ── BottomNav ─────────────────────────────────────────────────────────────────
// Floating, frosted-glass pill navigation bar.
// Usage (identical pattern to AppbarNav):
//
//   bottomNavigationBar: BottomNav(
//     currentIndex: _tab,
//     onTap: (i) => setState(() => _tab = i),
//   ),
//
// The widget reads its own bottom safe-area inset from MediaQuery so the
// caller never has to pass padding manually.

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    _NavDef(icon: Icons.home_outlined,          activeIcon: Icons.home_rounded),
    _NavDef(icon: Icons.grid_view_outlined,     activeIcon: Icons.grid_view_rounded),
    _NavDef(icon: Icons.shopping_bag_outlined,  activeIcon: Icons.shopping_bag_rounded),
    _NavDef(icon: Icons.receipt_long_outlined,  activeIcon: Icons.receipt_long_rounded),
    _NavDef(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final extra = bottomPadding > 0 ? bottomPadding : 8.0;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, extra + 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            height: 62,
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: AppColors.border.withValues(alpha: 0.7),
                width: 0.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF16213E).withValues(alpha: 0.10),
                  blurRadius: 24,
                  offset: const Offset(0, 6),
                ),
                BoxShadow(
                  color: const Color(0xFF16213E).withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              children: List.generate(
                _items.length,
                (i) => _NavItem(
                  def: _items[i],
                  index: i,
                  current: currentIndex,
                  onTap: onTap,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Data ──────────────────────────────────────────────────────────────────────

class _NavDef {
  final IconData icon;
  final IconData activeIcon;
  const _NavDef({required this.icon, required this.activeIcon});
}

// ── Item ──────────────────────────────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  final _NavDef def;
  final int index;
  final int current;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.def,
    required this.index,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final active = index == current;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: active ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              active ? def.activeIcon : def.icon,
              size: 22,
              color: active ? Colors.white : AppColors.secondaryText,
            ),
          ),
        ),
      ),
    );
  }
}
