import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/appbarnav/appbar_nav.dart';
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

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: _tab,
          children: const [
            _HomePage(),
            CategoriesScreen(),
            CartScreen(),
            OrdersScreen(),
            ProfileScreen(),
          ],
        ),
        bottomNavigationBar: _BottomNav(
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

                // Greeting + search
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

                // Categories
                const SizedBox(height: 28),
                const _SectionHeader(title: 'Shop by Category'),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: CategoriesSection(),
                ),

                // Hero banner
                const SizedBox(height: 28),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: FeatureProduct(),
                ),

                // Popular Picks
                const SizedBox(height: 30),
                _SectionHeader(
                    title: 'Popular Picks',
                    onSeeAll: () {}),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: PopularPicksSection(),
                ),

                // Best Sellers
                const SizedBox(height: 30),
                _SectionHeader(
                    title: 'Best Sellers',
                    onSeeAll: () {}),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: BestSellersSection(),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Reusable section header — title on the left, optional "See all" on the right.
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

// ── Bottom navigation ─────────────────────────────────────────────────────────

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  static const _items = [
    _NavDef(icon: Icons.home_rounded,           activeIcon: Icons.home_rounded,          label: 'Home'),
    _NavDef(icon: Icons.grid_view_rounded,      activeIcon: Icons.grid_view_rounded,     label: 'Categories'),
    _NavDef(icon: Icons.shopping_bag_outlined,  activeIcon: Icons.shopping_bag_rounded,  label: 'Cart'),
    _NavDef(icon: Icons.receipt_long_outlined,  activeIcon: Icons.receipt_long_rounded,  label: 'Orders'),
    _NavDef(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded,        label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border, width: 0.8)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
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
    );
  }
}

class _NavDef {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavDef(
      {required this.icon,
      required this.activeIcon,
      required this.label});
}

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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Active state: filled pill background
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 30,
              decoration: BoxDecoration(
                color:
                    active ? AppColors.primaryLight : Colors.transparent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                active ? def.activeIcon : def.icon,
                size: 20,
                color:
                    active ? AppColors.primary : AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    active ? FontWeight.w700 : FontWeight.w500,
                color: active
                    ? AppColors.primary
                    : AppColors.secondaryText,
              ),
              child: Text(def.label),
            ),
          ],
        ),
      ),
    );
  }
}
