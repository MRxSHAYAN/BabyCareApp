import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _notifs = [
    _Notif(
      icon: Icons.local_shipping_outlined,
      iconColor: AppColors.primary,
      iconBg: AppColors.primaryLight,
      title: 'Order Shipped!',
      body: 'Your order #TBH-10198 is on the way. Expected delivery by tomorrow.',
      time: '2 min ago',
      isNew: true,
    ),
    _Notif(
      icon: Icons.discount_outlined,
      iconColor: AppColors.error,
      iconBg: AppColors.errorLight,
      title: '20% OFF Just for You',
      body: 'Use code BABY20 on your next purchase. Valid for 48 hours only!',
      time: '1 hour ago',
      isNew: true,
    ),
    _Notif(
      icon: Icons.check_circle_outline_rounded,
      iconColor: AppColors.success,
      iconBg: AppColors.successLight,
      title: 'Order Delivered',
      body: 'Your order #TBH-10155 has been delivered. Hope you love it!',
      time: 'Yesterday',
      isNew: false,
    ),
    _Notif(
      icon: Icons.star_outline_rounded,
      iconColor: AppColors.rating,
      iconBg: AppColors.warningLight,
      title: 'Rate Your Purchase',
      body: "How was Johnson's Baby Soft Lotion? Leave a review and help others.",
      time: '2 days ago',
      isNew: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          size: 18, color: AppColors.text),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text('Notifications',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                        letterSpacing: -0.3,
                      )),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: const Text('Mark all read',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        )),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _notifs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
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
        color: n.isNew ? AppColors.notifNew : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: n.isNew
              ? AppColors.primary.withValues(alpha: 0.15)
              : AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: n.iconBg, shape: BoxShape.circle),
            child: Icon(n.icon, color: n.iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(n.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: n.isNew
                                ? FontWeight.w700
                                : FontWeight.w600,
                            color: AppColors.text,
                          )),
                    ),
                    if (n.isNew)
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(n.body,
                    style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                        height: 1.5)),
                const SizedBox(height: 5),
                Text(n.time,
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.hintText,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
