import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/user_profile.dart';
import '../models/group.dart';
import '../widgets/connection_avatar.dart';
import '../widgets/group_card.dart';
import '../widgets/social_post.dart';

/// Connect (Social) screen with connections, groups, and feed
class ConnectScreen extends StatelessWidget {
  const ConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AuraColors.backgroundDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AuraColors.textPrimary),
          onPressed: () {},
        ),
        title: const Text(
          'Connect',
          style: TextStyle(
            fontFamily: 'Playfair',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AuraColors.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.people_outline, color: AuraColors.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Discover Connections ─────────────────────────
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Text(
                'Discover Connections',
                style: AuraTextStyles.heading3,
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: MockData.connections.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: ConnectionAvatar(
                      connection: MockData.connections[index],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // ─── Groups ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Groups', style: AuraTextStyles.heading3),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'See all',
                      style: AuraTextStyles.body.copyWith(
                        color: AuraColors.gold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: MockData.groups.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GroupCard(group: MockData.groups[index]),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            const Divider(color: AuraColors.divider, height: 1),
            const SizedBox(height: 8),

            // ─── Social Feed ─────────────────────────────────
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: MockData.posts.length,
              separatorBuilder: (_, __) => const Divider(
                color: AuraColors.divider,
                height: 24,
              ),
              itemBuilder: (context, index) {
                return SocialPost(post: MockData.posts[index]);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
