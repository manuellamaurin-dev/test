import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/post.dart';

/// Social feed post widget for the Connect screen
class SocialPost extends StatelessWidget {
  final Post post;

  const SocialPost({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Author header
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(post.authorAvatarUrl),
              backgroundColor: AuraColors.backgroundCardLight,
              onBackgroundImageError: (_, __) {},
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.authorName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AuraColors.textPrimary,
                    ),
                  ),
                  Text(
                    post.timeAgo,
                    style: AuraTextStyles.caption,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.more_horiz,
                color: AuraColors.textMuted,
                size: 20,
              ),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Post content
        Text(
          post.content,
          style: AuraTextStyles.body.copyWith(
            height: 1.5,
            color: AuraColors.textSecondary,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        if (post.content.length > 100)
          GestureDetector(
            onTap: () {},
            child: Text(
              'More more.',
              style: AuraTextStyles.bodySmall.copyWith(
                color: AuraColors.textMuted,
              ),
            ),
          ),

        // Post image (if any)
        if (post.imageUrl != null) ...[
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              post.imageUrl!,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
        ],

        const SizedBox(height: 12),

        // Action buttons (Like, Comment, Share)
        Row(
          children: [
            _ActionButton(
              icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
              label: 'Like',
              color: post.isLiked ? AuraColors.red : AuraColors.textMuted,
              onTap: () {},
            ),
            const SizedBox(width: 24),
            _ActionButton(
              icon: Icons.chat_bubble_outline,
              label: 'Comment',
              color: AuraColors.textMuted,
              onTap: () {},
            ),
            const SizedBox(width: 24),
            _ActionButton(
              icon: Icons.share_outlined,
              label: 'Share',
              color: AuraColors.textMuted,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
