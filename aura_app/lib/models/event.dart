/// Model for events calendar
class Event {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
  final String city;
  final String category;
  final String price;
  final bool isFree;
  final bool isSaved;
  final String organizer;

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.location,
    required this.city,
    this.category = '',
    this.price = '',
    this.isFree = false,
    this.isSaved = false,
    this.organizer = '',
  });

  /// Format date range for display (e.g., "July 15" or "Aug 2-5")
  String get dateDisplay {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final month = months[startDate.month - 1];
    if (startDate.day == endDate.day && startDate.month == endDate.month) {
      return '$month ${startDate.day}';
    }
    return '$month ${startDate.day}-${endDate.day}';
  }

  String get monthAbbr {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[startDate.month - 1];
  }

  String get dayRange {
    if (startDate.day == endDate.day && startDate.month == endDate.month) {
      return '${startDate.day}';
    }
    return '${startDate.day}-${endDate.day}';
  }
}
