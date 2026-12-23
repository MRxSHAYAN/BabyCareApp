import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/app_state.dart';

// ── BottomNav ─────────────────────────────────────────────────────────────────
// Floating, frosted-glass pill navigation bar.
// Accepts an optional [appState] to show a badge on the cart tab.

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final AppState? appState;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.appState,
  });

  static const _items = [
    _NavDef(icon: Icons.home_outlined,          activeIcon: Icons.home_rounded,          isCart: false),
    _NavDef(icon: Icons.grid_view_outlined,     activeIcon: Icons.grid_view_rounded,     isCart: false),
    _NavDef(icon: Icons.shopping_bag_outlined,  activeIcon: Icons.shopping_bag_rounded,  isCart: true),
    _NavDef(icon: Icons.receipt_long_outlined,  activeIcon: Icons.receipt_long_rounded,  isCart: false),
    _NavDef(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded,        isCart: false),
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
            child: appState != null
                ? ListenableBuilder(
                    listenable: appState!,
                    builder: (_, __) => _buildRow(appState!.cartCount),
                  )
                : _buildRow(0),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(int cartCount) {
    return Row(
      children: List.generate(
        _items.length,
        (i) => _NavItem(
          def: _items[i],
          index: i,
          current: currentIndex,
          onTap: onTap,
          badgeCount: _items[i].isCart ? cartCount : 0,
        ),
      ),
    );
  }
}

// ── Data ──────────────────────────────────────────────────────────────────────

class _NavDef {
  final IconData icon;
  final IconData activeIcon;
  final bool isCart;
  const _NavDef({required this.icon, required this.activeIcon, required this.isCart});
}

// ── Item ──────────────────────────────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  final _NavDef def;
  final int index;
  final int current;
  final ValueChanged<int> onTap;
  final int badgeCount;

  const _NavItem({
    required this.def,
    required this.index,
    required this.current,
    required this.onTap,
    this.badgeCount = 0,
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
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Center(
                  child: Icon(
                    active ? def.activeIcon : def.icon,
                    size: 22,
                    color: active ? Colors.white : AppColors.secondaryText,
                  ),
                ),
                if (badgeCount > 0)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        badgeCount > 99 ? '99+' : '$badgeCount',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
