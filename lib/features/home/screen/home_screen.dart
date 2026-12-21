import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/profile.dart';
import 'package:babycare/features/appbarnav/appbar_nav.dart';
import 'package:babycare/features/bottomnav/bottom_nav.dart';
import 'package:babycare/features/cart/cart_screen.dart';
import 'package:babycare/features/categories/categories_screen.dart';
import 'package:babycare/features/home/widgets/best_sellers_section.dart';
import 'package:babycare/features/home/widgets/categories_section.dart';
import 'package:babycare/features/home/widgets/feature_product.dart';
import 'package:babycare/features/home/widgets/popular_picks_section.dart';
import 'package:babycare/features/home/widgets/search_bar_widget.dart';
import 'package:babycare/features/orders/orders_screen.dart';
import 'package:babycare/features/profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  final _profileNotifier = ProfileNotifier();

  @override
  void dispose() {
    _profileNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        extendBody: true,
        body: IndexedStack(
          index: _tab,
          children: [
            const _HomePage(),
            const CategoriesScreen(),
            const CartScreen(),
            const OrdersScreen(),
            ProfileScreen(notifier: _profileNotifier),
          ],
        ),
        bottomNavigationBar: BottomNav(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
        ),
      ),
    );
  }
}

// ── Home tab ──────────────────────────────────────────────────────────────────

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Silver frosted SliverAppBar
        const AppbarNav(),

        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Greeting + search ────────────────────
              _GreetingSection(),
              const SizedBox(height: 28),

              // ── Category filter ──────────────────────
              const _SectionHeader(title: 'Shop by Category'),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: CategoriesSection(),
              ),

              // ── Promo banner carousel ────────────────
              const SizedBox(height: 28),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: FeatureProduct(),
              ),

              // ── Popular picks ────────────────────────
              const SizedBox(height: 30),
              _SectionHeader(title: 'Popular Picks', onSeeAll: () {}),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: PopularPicksSection(),
              ),

              // ── Best sellers ─────────────────────────
              const SizedBox(height: 30),
              _SectionHeader(title: 'Best Sellers', onSeeAll: () {}),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: BestSellersSection(),
              ),

              // Clearance for the floating nav bar
              const SizedBox(height: 110),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Greeting section ──────────────────────────────────────────────────────────
// Shows a warm welcome line, a short tagline, and the search bar.
// Using a StatelessWidget so it stays simple — no state needed here.

class _GreetingSection extends StatelessWidget {
  const _GreetingSection();

  // Returns a time-of-day greeting.
  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting line
          Row(
            children: [
              Text(
                '$_greeting 👋',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // Main headline
          const Text(
            'Find what your\nbaby needs',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
              letterSpacing: -0.5,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 16),

          // Search bar
          const SearchBarWidget(),
          const SizedBox(height: 8),

          // Quick tag row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _QuickTag(label: 'New Arrivals', icon: Icons.star_outline_rounded),
                const SizedBox(width: 8),
                _QuickTag(label: 'Best Sellers', icon: Icons.trending_up_rounded),
                const SizedBox(width: 8),
                _QuickTag(label: 'On Sale', icon: Icons.local_offer_outlined),
                const SizedBox(width: 8),
                _QuickTag(label: 'Organic', icon: Icons.eco_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// A small tappable filter chip shown in the quick-tag row.
class _QuickTag extends StatelessWidget {
  final String label;
  final IconData icon;
  const _QuickTag({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;
  const _SectionHeader({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
              letterSpacing: -0.3,
            ),
          ),
          if (onSeeAll != null) ...[
            const Spacer(),
            GestureDetector(
              onTap: onSeeAll,
              child: const Text(
                'See all',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
