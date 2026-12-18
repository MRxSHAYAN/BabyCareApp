import 'package:flutter/material.dart';
import 'package:babycare/features/appbarnav/appbar_nav.dart';
import 'package:babycare/features/cart/cart_screen.dart';
import 'package:babycare/features/home/widgets/best_sellers_section.dart';
import 'package:babycare/features/home/widgets/categories_section.dart';
import 'package:babycare/features/home/widgets/feature_product.dart';
import 'package:babycare/features/home/widgets/search_bar_widget.dart';
import 'package:babycare/features/orders/orders_screen.dart';
import 'package:babycare/features/wishlist/wishlist_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  final _pages = const [
    _HomePage(),
    WishlistScreen(),
    CartScreen(),
    OrdersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      extendBody: true,
      body: _pages[_tab],
      bottomNavigationBar: _BottomNav(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
      ),
    );
  }
}

// ── Home tab content ──────────────────────────────────────────────────────────

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppbarNav(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SearchBarWidget(),
                  SizedBox(height: 20),
                  CategoriesSection(),
                  SizedBox(height: 20),
                  FeatureProduct(),
                  SizedBox(height: 28),
                  BestSellersSection(),
                  SizedBox(height: 110),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Floating bottom nav ───────────────────────────────────────────────────────

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 28,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavBtn(icon: Icons.home_rounded, index: 0, current: currentIndex, onTap: onTap),
            _NavBtn(icon: Icons.favorite_border_rounded, index: 1, current: currentIndex, onTap: onTap),
            _NavBtn(icon: Icons.shopping_bag_outlined, index: 2, current: currentIndex, onTap: onTap),
            _NavBtn(icon: Icons.receipt_long_outlined, index: 3, current: currentIndex, onTap: onTap),
          ],
        ),
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final int index;
  final int current;
  final ValueChanged<int> onTap;
  const _NavBtn({required this.icon, required this.index, required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF568BC6) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 24,
            color: active ? Colors.white : const Color(0xFF8A929E)),
      ),
    );
  }
}

