import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/event.dart';

/// Card widget for events on the Events Calendar screen
class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date badge
        _DateBadge(event: event),
        const SizedBox(width: 14),
        // Event content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event image
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  event.imageUrl,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: double.infinity,
                    height: 160,
                    decoration: BoxDecoration(
                      color: AuraColors.backgroundCardLight,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.event,
                      size: 40,
                      color: AuraColors.textMuted,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Title
              Text(
                event.title,
                style: AuraTextStyles.heading3,
              ),
              const SizedBox(height: 4),
              // Location & date
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 14,
                    color: AuraColors.gold,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    event.dateDisplay,
                    style: AuraTextStyles.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // View Details button
              SizedBox(
                height: 36,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AuraColors.gold,
                    foregroundColor: AuraColors.textOnGold,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('View Details'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Date badge showing month and day range
class _DateBadge extends StatelessWidget {
  final Event event;

  const _DateBadge({required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: AuraColors.gold.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AuraColors.gold.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            event.monthAbbr,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AuraColors.gold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            event.dayRange,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AuraColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
