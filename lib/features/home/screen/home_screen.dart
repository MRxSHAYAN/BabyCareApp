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

  // Single ProfileNotifier instance lives here, above all tabs.
  // Both ProfileScreen and EditProfileScreen receive it via constructor.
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
        // extendBody lets the floating nav sit visually above page content
        // without the Scaffold reserving space for it at the bottom.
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
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppbarNav(),

                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 6, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Find what your baby needs',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                          letterSpacing: -0.4,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 14),
                      SearchBarWidget(),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
                const _SectionHeader(title: 'Shop by Category'),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: CategoriesSection(),
                ),

                const SizedBox(height: 28),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: FeatureProduct(),
                ),

                const SizedBox(height: 30),
                _SectionHeader(title: 'Popular Picks', onSeeAll: () {}),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: PopularPicksSection(),
                ),

                const SizedBox(height: 30),
                _SectionHeader(title: 'Best Sellers', onSeeAll: () {}),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: BestSellersSection(),
                ),

                // Extra bottom clearance so content is not hidden by the nav.
                const SizedBox(height: 110),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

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


