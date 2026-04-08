/// Model for user profiles
class UserProfile {
  final String id;
  final String displayName;
  final String handle;
  final String avatarUrl;
  final String bio;
  final String location;
  final List<String> interests;
  final int connectionsCount;
  final int groupsCount;
  final bool isVerified;

  const UserProfile({
    required this.id,
    required this.displayName,
    required this.handle,
    required this.avatarUrl,
    this.bio = '',
    this.location = '',
    this.interests = const [],
    this.connectionsCount = 0,
    this.groupsCount = 0,
    this.isVerified = false,
  });
}

/// Model for connection suggestions
class Connection {
  final String id;
  final String name;
  final String avatarUrl;
  final String subtitle;

  const Connection({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.subtitle = 'Basic Info',
  });
}
