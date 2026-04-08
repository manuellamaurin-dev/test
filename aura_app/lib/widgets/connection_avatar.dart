import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/user_profile.dart';

/// Avatar widget for the Discover Connections section
class ConnectionAvatar extends StatelessWidget {
  final Connection connection;

  const ConnectionAvatar({super.key, required this.connection});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: SizedBox(
        width: 68,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar circle
            CircleAvatar(
              radius: 28,
              backgroundColor: AuraColors.gold.withOpacity(0.3),
              child: CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(connection.avatarUrl),
                backgroundColor: AuraColors.backgroundCardLight,
                onBackgroundImageError: (_, __) {},
              ),
            ),
            const SizedBox(height: 6),
            // Name
            Text(
              connection.name,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: AuraColors.textPrimary,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            // Subtitle
            Text(
              connection.subtitle,
              style: AuraTextStyles.caption,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
