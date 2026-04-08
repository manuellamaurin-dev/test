/// Model for safe spaces / guide directory locations
class Place {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String category;
  final double latitude;
  final double longitude;
  final String address;
  final String city;
  final double rating;
  final int reviewCount;
  final String distance;
  final bool isFavorite;
  final List<String> tags;
  final String openingHours;

  const Place({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.city,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.distance = '',
    this.isFavorite = false,
    this.tags = const [],
    this.openingHours = '',
  });

  Place copyWith({bool? isFavorite}) {
    return Place(
      id: id,
      name: name,
      description: description,
      imageUrl: imageUrl,
      category: category,
      latitude: latitude,
      longitude: longitude,
      address: address,
      city: city,
      rating: rating,
      reviewCount: reviewCount,
      distance: distance,
      isFavorite: isFavorite ?? this.isFavorite,
      tags: tags,
      openingHours: openingHours,
    );
  }
}
