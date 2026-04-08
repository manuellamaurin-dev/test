/// Model for travel journeys
class Journey {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String imageUrl;
  final String destination;
  final String country;
  final int durationDays;
  final String price;
  final List<String> highlights;
  final double rating;
  final bool isSaved;

  const Journey({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageUrl,
    required this.destination,
    required this.country,
    this.durationDays = 0,
    this.price = '',
    this.highlights = const [],
    this.rating = 0.0,
    this.isSaved = false,
  });
}
