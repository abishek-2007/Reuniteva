/// Immutable model representing a reunion report or community update in Reuniteva.
class ReunionItem {
  const ReunionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.location,
    required this.timeAgo,
    required this.isResolved,
    this.isUrgent = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String location;
  final String timeAgo;
  final bool isResolved;
  final bool isUrgent;

  factory ReunionItem.fromJson(Map<String, dynamic> json) {
    return ReunionItem(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      category: json['category'] as String,
      location: json['location'] as String? ?? 'Unknown location',
      timeAgo: json['timeAgo'] as String? ?? 'Just now',
      isResolved: json['isResolved'] as bool? ?? false,
      isUrgent: json['isUrgent'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'category': category,
        'location': location,
        'timeAgo': timeAgo,
        'isResolved': isResolved,
        'isUrgent': isUrgent,
      };
}
