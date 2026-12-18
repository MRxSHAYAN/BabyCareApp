import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/notifications/notifications_screen.dart';

class AppbarNav extends StatelessWidget {
  const AppbarNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      child: Row(
        children: [
          // Logo — ClipOval clips the image itself into a circle
          ClipOval(
            child: Image.asset(
              'assets/icons/logo.png',
              width: 38,
              height: 38,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 38,
                height: 38,
                color: AppColors.primaryLight,
                child: const Icon(Icons.child_care_rounded,
                    size: 20, color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Brand wordmark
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
                    text: 'The', style: TextStyle(color: AppColors.text)),
                TextSpan(
                    text: 'Baby',
                    style: TextStyle(color: AppColors.primary)),
                TextSpan(
                    text: 'Hub', style: TextStyle(color: AppColors.text)),
              ],
            ),
          ),

          const Spacer(),

          // Notification bell
          _IconBtn(
            icon: Icons.notifications_none_rounded,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const NotificationsScreen()),
            ),
          ),
          const SizedBox(width: 10),

          // User avatar
          ClipOval(
            child: Image.network(
              'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg'
              '?auto=compress&cs=tinysrgb&w=120',
              width: 38,
              height: 38,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 38,
                height: 38,
                color: AppColors.primaryLight,
                child: const Icon(Icons.person,
                    color: AppColors.primary, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, size: 19, color: AppColors.text),
      ),
    );
  }
}
