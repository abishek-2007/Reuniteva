import 'package:flutter/material.dart';

import '../models/reunion_item.dart';

/// Reusable card displaying a single [ReunionItem].
class ReunionCard extends StatelessWidget {
  const ReunionCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final ReunionItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Chip(
                    label: Text(item.category),
                    visualDensity: VisualDensity.compact,
                    side: BorderSide.none,
                    backgroundColor: colorScheme.primaryContainer,
                    labelStyle: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    item.isResolved ? Icons.check_circle : Icons.schedule,
                    size: 20,
                    color: item.isResolved
                        ? colorScheme.primary
                        : colorScheme.outline,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.subtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
