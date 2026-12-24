import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/app_state.dart';
import 'package:babycare/core/data/products.dart';
import 'package:babycare/core/data/profile.dart';
import 'package:babycare/core/services/api_service.dart';
import 'package:babycare/features/appbarnav/appbar_nav.dart';
import 'package:babycare/features/bottomnav/bottom_nav.dart';
import 'package:babycare/features/cart/cart_screen.dart';
import 'package:babycare/features/categories/categories_screen.dart';
import 'package:babycare/features/home/widgets/best_sellers_section.dart';
import 'package:babycare/features/home/widgets/feature_product.dart';
import 'package:babycare/features/home/widgets/popular_picks_section.dart';
import 'package:babycare/features/home/widgets/search_bar_widget.dart';
import 'package:babycare/features/orders/orders_screen.dart';
import 'package:babycare/features/profile/profile_screen.dart';
import 'package:babycare/features/search/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  final _profileNotifier = ProfileNotifier();
  final _appState = AppState();
  List<Product> _apiProducts = [];

  @override
  void initState() {
    super.initState();
    _loadApiData();
  }

  Future<void> _loadApiData() async {
    final api = ApiService();

    // Load products and user profile in parallel.
    final results = await Future.wait([
      api.fetchProducts(),
      api.fetchUser(),
    ]);

    final products = results[0] as List<Product>;
    final user = results[1] as UserProfile?;

    if (!mounted) return;

    // Always use local allProducts as base; append API products after local ones.
    if (products.isNotEmpty) {
      setState(() => _apiProducts = products);
    }
    // If API fails or returns nothing, _apiProducts stays empty and local data is used.

    if (user != null) {
      _profileNotifier.save(user);
    }
  }

  @override
  void dispose() {
    _profileNotifier.dispose();
    _appState.dispose();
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
            _HomePage(appState: _appState, apiProducts: _apiProducts),
            CategoriesScreen(appState: _appState),
            CartScreen(appState: _appState),
            const OrdersScreen(),
            ProfileScreen(notifier: _profileNotifier),
          ],
        ),
        bottomNavigationBar: BottomNav(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          appState: _appState,
        ),
      ),
    );
  }
}

// ── Home tab ──────────────────────────────────────────────────────────────────

class _HomePage extends StatefulWidget {
  final AppState appState;
  final List<Product> apiProducts;

  const _HomePage({required this.appState, required this.apiProducts});

  @override
  State<_HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<_HomePage> {
  String? _selectedCategory;

  static const List<_FilterOption> _filters = [
    _FilterOption(label: 'All',         category: null),
    _FilterOption(label: 'Baby Care',   category: Category.care),
    _FilterOption(label: 'Feeding',     category: Category.feeding),
    _FilterOption(label: 'Toys',        category: Category.toys),
    _FilterOption(label: 'Clothing',    category: Category.clothing),
    _FilterOption(label: 'Nursery',     category: Category.nursery),
    _FilterOption(label: 'Baby Gear',   category: Category.strollers),
  ];

  List<Product> _filter(List<Product> all) {
    if (_selectedCategory == null) return all;
    return all.where((p) => p.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Always use local data as base; append API products to best sellers only.
    final basePopular = popularPicks;
    final baseBestSellers = widget.apiProducts.isNotEmpty
        ? [...bestSellers, ...widget.apiProducts]
        : bestSellers;

    final filteredPopular = _filter(basePopular);
    final filteredBestSellers = _filter(baseBestSellers);

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        const AppbarNav(),

        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting + search
              _GreetingSection(appState: widget.appState),
              const SizedBox(height: 24),

              // Category filter chips
              const _SectionHeader(title: 'Browse by Category'),
              const SizedBox(height: 12),
              _CategoryFilterBar(
                filters: _filters,
                selected: _selectedCategory,
                onSelect: (cat) => setState(() => _selectedCategory = cat),
              ),

              // Banner carousel — not filtered
              const SizedBox(height: 28),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: FeatureProduct(),
              ),

              // Popular Picks — filtered
              const SizedBox(height: 30),
              _SectionHeader(
                title: _selectedCategory == null
                    ? 'Popular Picks'
                    : 'Popular Picks — ${_selectedCategory!}',
                onSeeAll: () {},
              ),
              const SizedBox(height: 14),
              filteredPopular.isEmpty
                  ? const _EmptyFilter()
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: PopularPicksSection(
                        products: filteredPopular,
                        appState: widget.appState,
                      ),
                    ),

              // Best Sellers — filtered
              const SizedBox(height: 30),
              _SectionHeader(
                title: _selectedCategory == null
                    ? 'Best Sellers'
                    : 'Best Sellers — ${_selectedCategory!}',
                onSeeAll: () {},
              ),
              const SizedBox(height: 14),
              filteredBestSellers.isEmpty
                  ? const _EmptyFilter()
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: BestSellersSection(
                        products: filteredBestSellers,
                        appState: widget.appState,
                      ),
                    ),

              const SizedBox(height: 110),
            ],
          ),
        ),
      ],
    );
  }
}

class _FilterOption {
  final String label;
  final String? category;
  const _FilterOption({required this.label, required this.category});
}

// ── Category filter bar ───────────────────────────────────────────────────────

class _CategoryFilterBar extends StatelessWidget {
  final List<_FilterOption> filters;
  final String? selected;
  final ValueChanged<String?> onSelect;

  const _CategoryFilterBar({
    required this.filters,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final f = filters[i];
          final active = f.category == selected;
          return GestureDetector(
            onTap: () => onSelect(f.category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: active ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: active ? AppColors.primary : AppColors.border,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                f.label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : AppColors.text,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Empty state for filtered results ─────────────────────────────────────────

class _EmptyFilter extends StatelessWidget {
  const _EmptyFilter();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Text(
        'No products in this category yet.',
        style: TextStyle(
          fontSize: 13,
          color: AppColors.secondaryText,
        ),
      ),
    );
  }
}

// ── Greeting section ──────────────────────────────────────────────────────────

class _GreetingSection extends StatelessWidget {
  final AppState appState;
  const _GreetingSection({required this.appState});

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
          Text(
            _greeting,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 4),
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
          SearchBarWidget(appState: appState),
          const SizedBox(height: 14),
          // Quick-tag chips
          SizedBox(
            height: 32,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _QuickChip(
                  icon: Icons.fiber_new,
                  label: 'New Arrivals',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SearchScreen(
                          query: 'new', appState: appState),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _QuickChip(
                  icon: Icons.trending_up,
                  label: 'Best Sellers',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SearchScreen(
                          query: 'best', appState: appState),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _QuickChip(
                  icon: Icons.local_offer,
                  label: 'On Sale',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SearchScreen(
                          query: 'sale', appState: appState),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _QuickChip(
                  icon: Icons.eco,
                  label: 'Organic',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SearchScreen(
                          query: 'organic', appState: appState),
                    ),
                  ),
                ),
              ],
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
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
                letterSpacing: -0.3,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onSeeAll != null) ...[
            const SizedBox(width: 8),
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

// ── Quick-tag chip ─────────────────────────────────────────────────────────────

class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickChip({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(16),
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
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
