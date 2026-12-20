import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class _Banner {
  final String tag;
  final String headline;
  final String sub;
  final String imageUrl;
  final Color bg;

  const _Banner({
    required this.tag,
    required this.headline,
    required this.sub,
    required this.imageUrl,
    required this.bg,
  });
}

const _banners = [
  _Banner(
    tag: '10% OFF',
    headline: 'Little Wonders,\nBigger Adventures.',
    sub: "Johnson's Nourishing Lotion",
    imageUrl:
        'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    bg: AppColors.primary,         // brand blue
  ),
  _Banner(
    tag: '15% OFF',
    headline: 'Gentle Care,\nEvery Single Day.',
    sub: 'Mustela Gentle Shampoo',
    imageUrl:
        'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    bg: AppColors.primaryDark,     // deeper blue — still on-brand
  ),
  _Banner(
    tag: 'NEW IN',
    headline: 'Born for\nSoft Comfort.',
    sub: 'Pampers Sensitive Collection',
    imageUrl:
        'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg'
        '?auto=compress&cs=tinysrgb&w=600',
    bg: Color(0xFF1E3A5F),         // dark navy — same family, clearly different
  ),
];

class FeatureProduct extends StatefulWidget {
  const FeatureProduct({super.key});

  @override
  State<FeatureProduct> createState() => _FeatureProductState();
}

class _FeatureProductState extends State<FeatureProduct> {
  int _page = 0;
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 185,
          child: PageView.builder(
            controller: _controller,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) => _BannerCard(banner: _banners[i]),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            final active = i == _page;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: active ? AppColors.primary : AppColors.border,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  final _Banner banner;
  const _BannerCard({required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 1),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: banner.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // ── Left content ──────────────────────────
          Expanded(
            flex: 11,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 8, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Discount tag
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      banner.tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Headline
                  Text(
                    banner.headline,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    banner.sub,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.72),
                      fontSize: 11,
                    ),
                  ),
                  const Spacer(),
                  // CTA
                  SizedBox(
                    height: 34,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: banner.bg,
                        elevation: 0,
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        textStyle: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                      child: const Text('Shop Now'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Right image ───────────────────────────
          Expanded(
            flex: 9,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 14, 14, 14),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  banner.imageUrl,
                  fit: BoxFit.cover,
                  height: double.infinity,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.inventory_2_outlined,
                        color: Colors.white38, size: 36),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
