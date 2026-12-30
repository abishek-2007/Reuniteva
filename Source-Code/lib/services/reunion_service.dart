import '../models/reunion_item.dart';

/// Service layer providing Reuniteva data.
/// Replace the sample list with API or database calls as the app grows.
class ReunionService {
  const ReunionService();

  Future<List<ReunionItem>> fetchItems() async {
    return const [
      ReunionItem(
        id: '1',
        title: 'Welcome to Reuniteva',
        subtitle: 'Your project is configured for responsive Android layouts.',
        category: 'Overview',
        isResolved: true,
      ),
      ReunionItem(
        id: '2',
        title: 'Modular Architecture',
        subtitle: 'Screens, widgets, models, services, assets, and themes are separated.',
        category: 'Structure',
        isResolved: true,
      ),
      ReunionItem(
        id: '3',
        title: 'Adaptive Breakpoints',
        subtitle: 'Automatically switches between phone list and tablet grid views.',
        category: 'Android UI',
        isResolved: true,
      ),
    ];
  }
}
