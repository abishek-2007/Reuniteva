import 'package:flutter/material.dart';

import '../models/reunion_item.dart';
import '../services/reunion_service.dart';
import '../themes/app_theme.dart';
import '../themes/responsive.dart';
import '../widgets/hero_banner.dart';
import '../widgets/reunion_card.dart';
import '../widgets/stat_tile.dart';

/// Main responsive dashboard screen for Reuniteva on Android devices.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ReunionService _service = const ReunionService();
  final TextEditingController _searchController = TextEditingController();

  late final Future<List<ReunionItem>> _itemsFuture;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  int _selectedNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _itemsFuture = _service.fetchItems();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ReunionItem> _filterItems(List<ReunionItem> items) {
    final query = _searchQuery.trim().toLowerCase();
    return items.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.location.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _showNewReportSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create a New Report',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                'Share key details so the community can help quickly.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Title',
                  hintText: 'e.g., Blue Backpack or Missing Cat',
                  prefixIcon: Icon(Icons.title_rounded),
                ),
              ),
              const SizedBox(height: 12),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Last Seen Location',
                  hintText: 'e.g., Central Station Entrance',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Draft saved. Connect a backend to submit.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.send_rounded, size: 18),
                  label: const Text('Submit Report'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBrandTitle() {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppTheme.navy,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.hub_rounded,
            size: 18,
            color: AppTheme.softOrange,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Reuniteva',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: FutureBuilder<List<ReunionItem>>(
        future: _itemsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Unable to load data: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final allItems = snapshot.data ?? const [];
          final filteredItems = _filterItems(allItems);
          final activeCount = allItems.where((e) => !e.isResolved).length;
          final resolvedCount = allItems.where((e) => e.isResolved).length;

          return LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final columns = Responsive.gridColumnsForWidth(width);
              final padding = Responsive.screenPadding(context);

              return CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: padding.copyWith(bottom: 12),
                    sliver: SliverToBoxAdapter(
                      child: HeroBanner(onCreateReport: _showNewReportSheet),
                    ),
                  ),
                  SliverPadding(
                    padding: padding.copyWith(top: 4, bottom: 12),
                    sliver: SliverToBoxAdapter(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                        decoration: InputDecoration(
                          hintText: 'Search items, pets, people, or locations...',
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: padding.copyWith(top: 0, bottom: 14),
                    sliver: SliverToBoxAdapter(
                      child: _StatsStrip(
                        total: allItems.length,
                        active: activeCount,
                        reunited: resolvedCount,
                        isCompact: width < 520,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 44,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(
                          horizontal: padding.left,
                        ),
                        itemCount: ReunionService.categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = ReunionService.categories[index];
                          final selected = category == _selectedCategory;
                          return ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            showCheckmark: false,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = category),
                          );
                        },
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: padding.copyWith(top: 18, bottom: 10),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Text(
                            'Recent Reports',
                            style: textTheme.titleLarge,
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.softOrangeTint,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${filteredItems.length}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.softOrangeDeep,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (filteredItems.isEmpty)
                    const SliverPadding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 44,
                                color: AppTheme.textMutedLight,
                              ),
                              SizedBox(height: 10),
                              Text('No matching reports found.'),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: padding.copyWith(top: 0, bottom: 96),
                      sliver: columns == 1
                          ? SliverList.separated(
                              itemCount: filteredItems.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) => ReunionCard(
                                item: filteredItems[index],
                              ),
                            )
                          : SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                mainAxisSpacing: 14,
                                crossAxisSpacing: 14,
                                mainAxisExtent: 188,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) => ReunionCard(
                                  item: filteredItems[index],
                                ),
                                childCount: filteredItems.length,
                              ),
                            ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = Responsive.isCompact(context);

    final destinations = const [
      (icon: Icons.home_outlined, selected: Icons.home_rounded, label: 'Home'),
      (
        icon: Icons.search_rounded,
        selected: Icons.saved_search_rounded,
        label: 'Explore'
      ),
      (
        icon: Icons.chat_bubble_outline_rounded,
        selected: Icons.chat_bubble_rounded,
        label: 'Alerts'
      ),
      (
        icon: Icons.person_outline_rounded,
        selected: Icons.person_rounded,
        label: 'Profile'
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: _buildBrandTitle(),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 14, left: 4),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.softOrangeTint,
              child: const Icon(
                Icons.person_rounded,
                size: 18,
                color: AppTheme.navy,
              ),
            ),
          ),
        ],
      ),
      body: isCompact
          ? _buildBody(context)
          : Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedNavIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedNavIndex = index),
                  labelType: NavigationRailLabelType.all,
                  destinations: destinations
                      .map(
                        (d) => NavigationRailDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selected),
                          label: Text(d.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _buildBody(context)),
              ],
            ),
      bottomNavigationBar: isCompact
          ? NavigationBar(
              selectedIndex: _selectedNavIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedNavIndex = index),
              destinations: destinations
                  .map(
                    (d) => NavigationDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selected),
                      label: d.label,
                    ),
                  )
                  .toList(),
            )
          : null,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showNewReportSheet,
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Report'),
      ),
    );
  }
}

class _StatsStrip extends StatelessWidget {
  const _StatsStrip({
    required this.total,
    required this.active,
    required this.reunited,
    required this.isCompact,
  });

  final int total;
  final int active;
  final int reunited;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      StatTile(
        label: 'Total Reports',
        value: '$total',
        icon: Icons.assignment_outlined,
        accentColor: AppTheme.navy,
        tintColor: const Color(0xFFE6EEF6),
      ),
      StatTile(
        label: 'Active Cases',
        value: '$active',
        icon: Icons.bolt_rounded,
        accentColor: AppTheme.softOrangeDeep,
        tintColor: AppTheme.softOrangeTint,
      ),
      StatTile(
        label: 'Reunited',
        value: '$reunited',
        icon: Icons.verified_rounded,
        accentColor: const Color(0xFF1B7A4B),
        tintColor: const Color(0xFFE7F6EF),
      ),
    ];

    if (isCompact) {
      return SizedBox(
        height: 74,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: tiles.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (context, index) => SizedBox(
            width: 168,
            child: tiles[index],
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(child: tiles[0]),
        const SizedBox(width: 12),
        Expanded(child: tiles[1]),
        const SizedBox(width: 12),
        Expanded(child: tiles[2]),
      ],
    );
  }
}
