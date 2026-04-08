import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/place.dart';

/// Card widget for safe spaces carousel on the Guide screen
class SafeSpaceCard extends StatelessWidget {
  final Place place;

  const SafeSpaceCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        color: AuraColors.backgroundCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with favorite button
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.network(
                  place.imageUrl,
                  width: 140,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 140,
                    height: 80,
                    color: AuraColors.backgroundCardLight,
                    child: const Icon(
                      Icons.image,
                      color: AuraColors.textMuted,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AuraColors.backgroundDark.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    place.isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    size: 16,
                    color: place.isFavorite
                        ? AuraColors.red
                        : AuraColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          // Info section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AuraColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  // Rating stars
                  Row(
                    children: [
                      ...List.generate(5, (index) {
                        return Icon(
                          index < place.rating.floor()
                              ? Icons.star
                              : (index < place.rating
                                  ? Icons.star_half
                                  : Icons.star_border),
                          size: 12,
                          color: AuraColors.starYellow,
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    place.distance.isNotEmpty ? place.distance : 'Distance',
                    style: AuraTextStyles.caption,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
