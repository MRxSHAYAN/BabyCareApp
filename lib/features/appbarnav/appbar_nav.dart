import 'package:flutter/material.dart';

class AppbarNav extends StatelessWidget {
  const AppbarNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
              children: [
                TextSpan(
                  text: 'Baby',
                  style: TextStyle(color: Color(0xFF568BC6)),
                ),
                TextSpan(
                  text: 'Care',
                  style: TextStyle(color: Color(0xFF1A1D1F)),
                ),
              ],
            ),
          ),
          const Spacer(),

          // Bell
          _CircleBtn(
            icon: Icons.notifications_none_rounded,
            onTap: () {},
          ),
          const SizedBox(width: 10),

          // Avatar
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.network(
              'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg'
              '?auto=compress&cs=tinysrgb&w=120&h=120&fit=crop',
              width: 44,
              height: 44,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFFB8D4F5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 22),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: 21, color: const Color(0xFF1A1D1F)),
      ),
    );
  }
}
