import 'package:flutter/material.dart';

import '../models/reunion_item.dart';
import '../services/reunion_service.dart';
import '../themes/responsive.dart';
import '../widgets/reunion_card.dart';

/// Main responsive home screen for Reuniteva on Android devices.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ReunionService _service = const ReunionService();
  late final Future<List<ReunionItem>> _itemsFuture;

  @override
  void initState() {
    super.initState();
    _itemsFuture = _service.fetchItems();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reuniteva'),
      ),
      body: SafeArea(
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

            final items = snapshot.data ?? const [];
            if (items.isEmpty) {
              return const Center(child: Text('No items available yet.'));
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                final columns = Responsive.gridColumnsForWidth(constraints.maxWidth);
                final padding = Responsive.screenPadding(context);

                return CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: padding.copyWith(bottom: 8),
                      sliver: SliverToBoxAdapter(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Reuniteva Workspace',
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Responsive Flutter starter configured for Android phones, foldables, and tablets.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: padding.copyWith(top: 8),
                      sliver: columns == 1
                          ? SliverList.separated(
                              itemCount: items.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 12),
                              itemBuilder: (context, index) => ReunionCard(
                                item: items[index],
                              ),
                            )
                          : SliverGrid(
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                childAspectRatio: columns == 2 ? 1.7 : 1.5,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) => ReunionCard(
                                  item: items[index],
                                ),
                                childCount: items.length,
                              ),
                            ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
