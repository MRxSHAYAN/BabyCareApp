import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _notifs = [
    _Notif(
      icon: Icons.local_shipping_outlined,
      iconColor: Color(0xFF568BC6),
      iconBg: Color(0xFFE6F0FB),
      title: 'Order Shipped!',
      body: 'Your order #BC-10198 is on the way. Expected delivery by tomorrow.',
      time: '2 min ago',
      isNew: true,
    ),
    _Notif(
      icon: Icons.discount_outlined,
      iconColor: Color(0xFFFF6B6B),
      iconBg: Color(0xFFFFEEEE),
      title: '20% OFF Just for You',
      body: 'Use code BABY20 on your next purchase. Valid for 48 hours only!',
      time: '1 hour ago',
      isNew: true,
    ),
    _Notif(
      icon: Icons.check_circle_outline_rounded,
      iconColor: Color(0xFF34C99B),
      iconBg: Color(0xFFE6FAF4),
      title: 'Order Delivered',
      body: 'Your order #BC-10155 has been delivered. Hope you love it!',
      time: 'Yesterday',
      isNew: false,
    ),
    _Notif(
      icon: Icons.star_outline_rounded,
      iconColor: Color(0xFFFFC107),
      iconBg: Color(0xFFFFF8E6),
      title: 'Rate Your Purchase',
      body: 'How was Johnson\'s Baby Soft Lotion? Leave a review and help others.',
      time: '2 days ago',
      isNew: false,
    ),
    _Notif(
      icon: Icons.inventory_2_outlined,
      iconColor: Color(0xFF9B6FD4),
      iconBg: Color(0xFFF2EEFF),
      title: 'Back in Stock',
      body: 'Mustela Gentle Baby Oil is back in stock. Grab yours before it\'s gone!',
      time: '3 days ago',
      isNew: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          size: 20, color: Color(0xFF1A1D1F)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1D1F),
                      letterSpacing: -0.4,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Mark all read',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF568BC6),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _notifs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _NotifCard(n: _notifs[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Notif {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String body;
  final String time;
  final bool isNew;
  const _Notif({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.body,
    required this.time,
    required this.isNew,
  });
}

class _NotifCard extends StatelessWidget {
  final _Notif n;
  const _NotifCard({required this.n});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: n.isNew
            ? const Color(0xFFEEF4FB)
            : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: n.isNew
            ? Border.all(color: const Color(0xFFB8D4F5), width: 1)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon circle
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: n.iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(n.icon, color: n.iconColor, size: 22),
          ),
          const SizedBox(width: 14),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        n.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: n.isNew ? FontWeight.w700 : FontWeight.w600,
                          color: const Color(0xFF1A1D1F),
                        ),
                      ),
                    ),
                    if (n.isNew)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF568BC6),
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  n.body,
                  style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8A929E),
                      height: 1.5),
                ),
                const SizedBox(height: 6),
                Text(
                  n.time,
                  style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFFB8BFC8),
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

