import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';

/// Profile & Settings screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return Scaffold(
      backgroundColor: AuraColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AuraColors.backgroundDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AuraColors.textPrimary),
          onPressed: () {},
        ),
        title: const Text(
          'Profile & Settings',
          style: TextStyle(
            fontFamily: 'Playfair',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AuraColors.gold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // ─── Avatar with edit button ─────────────────────
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundColor: AuraColors.gold,
                  child: CircleAvatar(
                    radius: 52,
                    backgroundImage: NetworkImage(user.avatarUrl),
                    backgroundColor: AuraColors.backgroundCard,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AuraColors.backgroundCard,
                      shape: BoxShape.circle,
                      border: Border.all(color: AuraColors.gold, width: 1.5),
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 16,
                      color: AuraColors.gold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ─── Name & Handle ───────────────────────────────
            Text(user.displayName, style: AuraTextStyles.heading2),
            const SizedBox(height: 4),
            Text(
              user.handle,
              style: AuraTextStyles.bodySmall.copyWith(
                color: AuraColors.textMuted,
              ),
            ),
            const SizedBox(height: 16),

            // ─── Bio ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  Text(
                    user.bio,
                    style: AuraTextStyles.bodySmall.copyWith(
                      color: AuraColors.textSecondary,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Read More',
                      style: AuraTextStyles.bodySmall.copyWith(
                        color: AuraColors.gold,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ─── My Saved Places/Events/Journeys ─────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My Saved Places/Events/Journeys',
                    style: AuraTextStyles.heading3,
                  ),
                  const SizedBox(height: 12),
                  // Grid of saved items
                  SizedBox(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        final images = [
                          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=200',
                          'https://images.unsplash.com/photo-1523805009345-7448845a9e53?w=200',
                          'https://images.unsplash.com/photo-1516306580123-e6e52b1b7b5f?w=200',
                          'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=200',
                          'https://images.unsplash.com/photo-1580060839134-75a5edca2e99?w=200',
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              images[index],
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 80,
                                height: 80,
                                color: AuraColors.backgroundCardLight,
                                child: const Icon(
                                  Icons.image,
                                  color: AuraColors.textMuted,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ─── Safety Settings ─────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _SettingsTile(
                icon: Icons.verified_user_outlined,
                iconColor: AuraColors.green,
                title: 'Safety Settings',
                onTap: () {},
              ),
            ),
            const SizedBox(height: 16),

            // ─── Feedback & Reporting ────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AuraColors.red.withOpacity(0.15),
                    foregroundColor: AuraColors.red,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Feedback & Reporting',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AuraColors.red,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AuraColors.backgroundCard,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: AuraTextStyles.body),
            ),
            const Icon(
              Icons.chevron_right,
              color: AuraColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
