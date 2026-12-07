import 'package:flutter/material.dart';

class AppbarNav extends StatelessWidget implements PreferredSizeWidget {
  const AppbarNav({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF4F6FA),
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: 68,
      titleSpacing: 20,
      title: const Text(
        'BabyCare',
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1A1D1F),
          letterSpacing: -0.5,
        ),
      ),
      actions: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF1A1D1F),
            ),
            onPressed: () {},
          ),
        ),
        const SizedBox(width: 12),
        const CircleAvatar(
          radius: 22,
          // backgroundColor: Color(0xFFE2E8F0),
          backgroundImage: NetworkImage(
            'https://i.pinimg.com/1200x/b2/d8/6a/b2d86a1904b96e80e950042df2cd2d6e.jpg',
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(68);
}