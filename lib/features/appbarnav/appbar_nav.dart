import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/notifications/notifications_screen.dart';

// ── AppbarNav ─────────────────────────────────────────────────────────────────
// A frosted-silver SliverAppBar used at the top of the Home tab.
//
// Usage — drop it as the first sliver inside a CustomScrollView:
//
//   CustomScrollView(
//     slivers: [
//       const AppbarNav(),
//       SliverToBoxAdapter(child: ...),
//     ],
//   )
//
// It collapses from expandedHeight (80) down to the pinned kToolbarHeight
// as the user scrolls. The frosted glass surface and subtle bottom border
// give it a "silver" premium feel without any gradients.

class AppbarNav extends StatelessWidget {
  const AppbarNav({super.key});

  // How tall the bar is when fully expanded.
  static const double _expandedHeight = 80;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: false,
      expandedHeight: _expandedHeight,
      toolbarHeight: kToolbarHeight,       // 56 — standard collapsed height
      backgroundColor: Colors.transparent, // let the flexibleSpace control color
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      // The flexible space contains the actual bar content and handles
      // the frosted-glass background itself.
      flexibleSpace: _SilverFlexibleSpace(context: context),
    );
  }
}

// ── Flexible space — the visual bar ──────────────────────────────────────────

class _SilverFlexibleSpace extends StatelessWidget {
  final BuildContext context;
  const _SilverFlexibleSpace({required this.context});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        // How far the bar has collapsed: 0.0 = fully expanded, 1.0 = collapsed.
        final expandedHeight = AppbarNav._expandedHeight + MediaQuery.of(ctx).padding.top;
        final collapsedHeight = kToolbarHeight + MediaQuery.of(ctx).padding.top;
        final collapseProgress = ((expandedHeight - constraints.maxHeight) /
                (expandedHeight - collapsedHeight))
            .clamp(0.0, 1.0);

        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: BoxDecoration(
                // Silver surface: white at 90% opacity with a very faint
                // cool-grey tint — classic frosted silver look.
                color: Color.lerp(
                  const Color(0xFFF8F9FB).withValues(alpha: 0.92),
                  const Color(0xFFFFFFFF).withValues(alpha: 0.96),
                  collapseProgress,
                ),
                border: const Border(
                  bottom: BorderSide(
                    color: Color(0xFFE2E5EA),
                    width: 0.8,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF16213E)
                        .withValues(alpha: 0.06 * collapseProgress),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  // Fade the padding slightly as it collapses.
                  padding: EdgeInsets.fromLTRB(
                    20,
                    8 + (8 * (1 - collapseProgress)),
                    20,
                    8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ── Logo ────────────────────────────────
                      ClipOval(
                        child: Image.asset(
                          'assets/icons/logo.png',
                          width: 36,
                          height: 36,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Image.asset(
                            'assets/icons/app_icon.png',
                            width: 36,
                            height: 36,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      // ── Wordmark ─────────────────────────────
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            fontFamily: 'Roboto',
                          ),
                          children: [
                            TextSpan(
                                text: 'The',
                                style: TextStyle(color: AppColors.text)),
                            TextSpan(
                                text: 'Baby',
                                style: TextStyle(color: AppColors.primary)),
                            TextSpan(
                                text: 'Hub',
                                style: TextStyle(color: AppColors.text)),
                          ],
                        ),
                      ),

                      const Spacer(),

                      // ── Notification bell ────────────────────
                      _NavBtn(
                        icon: Icons.notifications_none_rounded,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const NotificationsScreen()),
                        ),
                      ),
                      const SizedBox(width: 8),

                      // ── User avatar ──────────────────────────
                      ClipOval(
                        child: Image.network(
                          'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg'
                          '?auto=compress&cs=tinysrgb&w=120',
                          width: 34,
                          height: 34,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => ClipOval(
                            child: Image.asset(
                              'assets/icons/logo.png',
                              width: 34,
                              height: 34,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ── Small icon button used in the bar ─────────────────────────────────────────

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _NavBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          // Slightly more opaque than the bar itself so it reads as a button.
          color: const Color(0xFFEEF0F3),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFDDE0E5), width: 0.8),
        ),
        child: Icon(icon, size: 18, color: AppColors.text),
      ),
    );
  }
}
