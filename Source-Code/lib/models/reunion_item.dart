/// Immutable model representing a reunion item or update in Reuniteva.
class ReunionItem {
  const ReunionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.isResolved,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final bool isResolved;

  factory ReunionItem.fromJson(Map<String, dynamic> json) {
    return ReunionItem(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      category: json['category'] as String,
      isResolved: json['isResolved'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'category': category,
        'isResolved': isResolved,
      };
}
