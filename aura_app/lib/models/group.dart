/// Model for community groups
class Group {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  final int memberCount;
  final bool isJoined;
  final String category;

  const Group({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description = '',
    this.memberCount = 0,
    this.isJoined = false,
    this.category = '',
  });
}
