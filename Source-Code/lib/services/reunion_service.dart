import '../models/reunion_item.dart';

/// Service layer providing Reuniteva data.
/// Replace the sample list with API or database calls as the app grows.
class ReunionService {
  const ReunionService();

  static const List<String> categories = [
    'All',
    'People',
    'Items',
    'Pets',
    'Community',
  ];

  Future<List<ReunionItem>> fetchItems() async {
    return const [
      ReunionItem(
        id: '1',
        title: 'Blue Leather Backpack',
        subtitle: 'Found near the main transit hub entrance with a silver keychain.',
        category: 'Items',
        location: 'Central Station',
        timeAgo: '15m ago',
        isResolved: false,
        isUrgent: true,
      ),
      ReunionItem(
        id: '2',
        title: 'Golden Retriever "Milo"',
        subtitle: 'Friendly dog wearing a navy collar spotted near the park lake.',
        category: 'Pets',
        location: 'City Botanical Park',
        timeAgo: '1h ago',
        isResolved: false,
      ),
      ReunionItem(
        id: '3',
        title: 'Community Help Desk Live',
        subtitle: 'Volunteers are active this weekend to coordinate verified handovers.',
        category: 'Community',
        location: 'Downtown Plaza',
        timeAgo: '3h ago',
        isResolved: true,
      ),
      ReunionItem(
        id: '4',
        title: 'Reunited: Elderly Visitor',
        subtitle: 'Safely reunited with family members through neighborhood alerts.',
        category: 'People',
        location: 'North Market Rd',
        timeAgo: '5h ago',
        isResolved: true,
      ),
      ReunionItem(
        id: '5',
        title: 'Silver Prescription Glasses',
        subtitle: 'Left inside a dark hard case on the second-floor reading table.',
        category: 'Items',
        location: 'Public Library',
        timeAgo: '8h ago',
        isResolved: false,
      ),
      ReunionItem(
        id: '6',
        title: 'Missing Tabby Cat "Luna"',
        subtitle: 'Responds to her name; last seen around Maple Street gardens.',
        category: 'Pets',
        location: 'Maple Street',
        timeAgo: '1d ago',
        isResolved: false,
        isUrgent: true,
      ),
    ];
  }
}
