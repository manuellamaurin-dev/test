import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/place.dart';
import '../widgets/safe_space_card.dart';

/// The Guide - Directory screen with map and safe spaces carousel
class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  final List<Place> _places = MockData.safeSpaces;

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
          'The Guide',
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
            icon: const Icon(Icons.search, color: AuraColors.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Map area
          Expanded(
            flex: 3,
            child: _MapPlaceholder(places: _places),
          ),
          // Safe Spaces section
          Expanded(
            flex: 2,
            child: _SafeSpacesSection(places: _places),
          ),
        ],
      ),
    );
  }
}

/// Placeholder map widget (replace with Google Maps in production)
class _MapPlaceholder extends StatelessWidget {
  final List<Place> places;

  const _MapPlaceholder({required this.places});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AuraColors.backgroundCard,
        borderRadius: BorderRadius.circular(16),
        // Simulated map background
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=800',
          ),
          fit: BoxFit.cover,
          opacity: 0.6,
        ),
      ),
      child: Stack(
        children: [
          // Map overlay gradient
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AuraColors.backgroundDark.withOpacity(0.3),
                ],
              ),
            ),
          ),
          // Map pins
          ...places.asMap().entries.map((entry) {
            final index = entry.key;
            final place = entry.value;
            // Position pins at different spots on the "map"
            final positions = [
              const Offset(0.15, 0.25),
              const Offset(0.55, 0.20),
              const Offset(0.10, 0.60),
              const Offset(0.65, 0.55),
            ];
            final pos = positions[index % positions.length];

            return Positioned(
              left: pos.dx * MediaQuery.of(context).size.width - 32,
              top: pos.dy * 250,
              child: _MapPin(place: place),
            );
          }),
          // "Custom Map Pins" label
          Positioned(
            right: 50,
            top: 80,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AuraColors.backgroundCard.withOpacity(0.9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Custom Map\nPins',
                style: TextStyle(
                  fontSize: 11,
                  color: AuraColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final Place place;

  const _MapPin({required this.place});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AuraColors.backgroundCard.withOpacity(0.95),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AuraColors.gold.withOpacity(0.3)),
          ),
          child: Text(
            place.name.length > 25
                ? '${place.name.substring(0, 25)}...'
                : place.name,
            style: const TextStyle(
              fontSize: 10,
              color: AuraColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: AuraColors.gold,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: const Icon(
            Icons.location_on,
            size: 14,
            color: AuraColors.textOnGold,
          ),
        ),
      ],
    );
  }
}

class _SafeSpacesSection extends StatelessWidget {
  final List<Place> places;

  const _SafeSpacesSection({required this.places});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Safe Spaces', style: AuraTextStyles.heading3),
                Text(
                  'Carousel',
                  style: AuraTextStyles.bodySmall.copyWith(
                    color: AuraColors.gold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Horizontal carousel
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: places.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: SafeSpaceCard(place: places[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
