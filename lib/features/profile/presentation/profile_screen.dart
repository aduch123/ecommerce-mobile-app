import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/profile_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/loading_state.dart';
import '../../../core/widgets/error_state.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Light background behind the overlapping card
      body: profileAsync.when(
        loading: () => const LoadingState(),
        error: (e, _) => ErrorState(
          message: 'Could not load your profile.',
          onRetry: () => ref.invalidate(userProfileProvider),
        ),
        data: (profile) => SafeArea(
          child: Column(
            children: [
              // -------------------- HEADER --------------------
              Container(
                width: double.infinity,
                color: AppColors.primaryGreen,
                padding: const EdgeInsets.only(top: 24, bottom: 40, left: 20, right: 20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 38,
                      backgroundColor: AppColors.accentGold,
                      child: Text(
                        profile.initials,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87, // Dark text on gold avatar
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      profile.fullName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      profile.email,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              
              // -------------------- MENU CARD --------------------
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      // Negative top margin to pull the card up over the green header
                      transform: Matrix4.translationValues(0, -24, 0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                        // Our established "cool, little" floating shadow
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 12,
                            spreadRadius: -2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      // CRITICAL: min size prevents disproportionate stretching on any screen width
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 8),
                          _buildMenuTile(
                            icon: Icons.location_on_outlined,
                            iconBgColor: const Color(0xFFF5F7F6),
                            title: 'Shipping address',
                            subtitle: 'Manage your delivery addresses',
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                          ),
                          _buildMenuTile(
                            icon: Icons.dark_mode_outlined,
                            iconBgColor: const Color(0xFFF5F7F6),
                            title: 'Dark mode',
                            subtitle: 'Switch between light and dark',
                            trailing: Switch(
                              value: false, // Your exact placeholder logic
                              onChanged: (_) {
                                // Real dark mode toggle — Tier 2, not built yet
                              },
                              activeColor: AppColors.primaryGreen,
                            ),
                          ),
                          _buildMenuTile(
                            icon: Icons.security_outlined,
                            iconBgColor: const Color(0xFFF5F7F6),
                            title: 'Account & security',
                            subtitle: 'Password, 2FA and more',
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                          ),
                          _buildMenuTile(
                            icon: Icons.logout_rounded,
                            iconBgColor: const Color(0xFFFFE8E8), // Light red background
                            title: 'Log out',
                            titleColor: AppColors.danger,
                            subtitle: 'Sign out from your account',
                            subtitleColor: Colors.grey.shade600,
                            trailing: const Icon(Icons.chevron_right, color: AppColors.danger),
                            onTap: () => ref.read(authProvider.notifier).logout(), // Your exact logic preserved
                          ),
                        ],
                      ),
                    ),
                    // -------------------- FOOTER --------------------
                    const Padding(
                      padding: EdgeInsets.only(top: 12, bottom: 20),
                      child: Center(
                        child: Text(
                          'Version 1.0.0',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------- HELPER WIDGET --------------------
  Widget _buildMenuTile({
    required IconData icon,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    Color titleColor = Colors.black87,
    Color subtitleColor = Colors.grey,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primaryGreen, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}