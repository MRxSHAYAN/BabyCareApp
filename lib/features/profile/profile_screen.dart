import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/profile.dart';
import 'package:babycare/features/auth/auth_screen.dart';
import 'package:babycare/features/profile/edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileNotifier notifier;
  const ProfileScreen({super.key, required this.notifier});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: notifier,
      builder: (context, _) {
        final p = notifier.profile;
        final canPop = Navigator.canPop(context);

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            child: Column(
              children: [
                // ── Dark hero header ───────────────────
                Container(
                  width: double.infinity,
                  color: AppColors.profileHeader,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                      child: Column(
                        children: [
                          // Top bar: back (if nested) · title · edit button
                          Row(
                            children: [
                              if (canPop)
                                _HeaderBtn(
                                  icon: Icons.arrow_back_rounded,
                                  onTap: () => Navigator.pop(context),
                                )
                              else
                                const SizedBox(width: 36),
                              const Spacer(),
                              const Text(
                                'Profile',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              _HeaderBtn(
                                icon: Icons.edit_outlined,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditProfileScreen(notifier: notifier),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Avatar
                          ProfileAvatar(
                            imageBytes: p.imageBytes,
                            networkImageUrl: p.networkImageUrl,
                            size: 72,
                          ),
                          const SizedBox(height: 10),

                          Text(
                            p.fullName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            p.email,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.75),
                            ),
                          ),
                          if (p.phone.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              p.phone,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.55),
                              ),
                            ),
                          ],
                          const SizedBox(height: 20),

                          // Stats row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _Stat(label: 'Orders',  value: '12'),
                              _StatDivider(),
                              _Stat(label: 'Wishlist', value: '8'),
                              _StatDivider(),
                              _Stat(label: 'Reviews', value: '5'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Menu sections ──────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _SectionLabel('Account'),
                      const SizedBox(height: 10),
                      _MenuGroup(items: [
                        _MenuItem(
                          icon: Icons.person_outline_rounded,
                          iconColor: AppColors.primary,
                          iconBg: AppColors.primaryLight,
                          label: 'Personal Info',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EditProfileScreen(notifier: notifier),
                            ),
                          ),
                        ),
                        _MenuItem(
                          icon: Icons.location_on_outlined,
                          iconColor: AppColors.error,
                          iconBg: AppColors.errorLight,
                          label: 'Delivery Address',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EditProfileScreen(notifier: notifier),
                            ),
                          ),
                        ),
                        _MenuItem(
                          icon: Icons.credit_card_outlined,
                          iconColor: AppColors.success,
                          iconBg: AppColors.successLight,
                          label: 'Payment Methods',
                          onTap: () {},
                        ),
                      ]),

                      const SizedBox(height: 20),
                      const _SectionLabel('Preferences'),
                      const SizedBox(height: 10),
                      _MenuGroup(items: [
                        _MenuItem(
                          icon: Icons.notifications_none_rounded,
                          iconColor: AppColors.warning,
                          iconBg: AppColors.warningLight,
                          label: 'Notifications',
                          onTap: () {},
                        ),
                        _MenuItem(
                          icon: Icons.lock_outline_rounded,
                          iconColor: AppColors.primaryDark,
                          iconBg: AppColors.primaryLight,
                          label: 'Privacy & Security',
                          onTap: () {},
                        ),
                        _MenuItem(
                          icon: Icons.help_outline_rounded,
                          iconColor: AppColors.primary,
                          iconBg: AppColors.primaryLight,
                          label: 'Help & Support',
                          onTap: () {},
                        ),
                      ]),

                      // ── Sign out button ─────────────────
                      // Lives in the scroll so it's never hidden by the
                      // floating bottom nav and never conflicts with any
                      // parent Scaffold's bottomNavigationBar.
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AuthScreen()),
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: AppColors.errorLight,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.error.withValues(alpha: 0.25),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.logout_rounded,
                                  color: AppColors.error, size: 18),
                              SizedBox(width: 8),
                              Text(
                                'Sign Out',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.error,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Bottom padding clears the floating nav bar
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Small icon button in the dark hero header ─────────────────────────────────

class _HeaderBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _HeaderBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 17, color: Colors.white),
      ),
    );
  }
}

// ── Stat chip (Orders / Wishlist / Reviews) ───────────────────────────────────

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      color: Colors.white.withValues(alpha: 0.2),
    );
  }
}

// ── Section label ─────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.secondaryText,
        letterSpacing: 0.6,
      ),
    );
  }
}

// ── Menu group ────────────────────────────────────────────────────────────────

class _MenuGroup extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          return Column(
            children: [
              items[i],
              if (i < items.length - 1)
                const Divider(
                  height: 1,
                  indent: 54,
                  color: AppColors.divider,
                ),
            ],
          );
        }),
      ),
    );
  }
}

// ── Menu item ─────────────────────────────────────────────────────────────────

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 17),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: AppColors.hintText,
            ),
          ],
        ),
      ),
    );
  }
}
