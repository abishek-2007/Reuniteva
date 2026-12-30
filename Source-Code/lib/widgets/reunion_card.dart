import 'package:flutter/material.dart';

import '../models/reunion_item.dart';
import '../themes/app_theme.dart';

/// Modern rounded white card displaying a single [ReunionItem].
class ReunionCard extends StatelessWidget {
  const ReunionCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final ReunionItem item;
  final VoidCallback? onTap;

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'people':
        return Icons.people_alt_rounded;
      case 'items':
        return Icons.work_outline_rounded;
      case 'pets':
        return Icons.pets_rounded;
      case 'community':
        return Icons.volunteer_activism_rounded;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final badgeBg = item.isResolved
        ? (isDark ? const Color(0xFF1A3A2E) : const Color(0xFFE7F6EF))
        : (isDark ? const Color(0xFF3E2B1E) : AppTheme.softOrangeTint);
    final badgeFg = item.isResolved
        ? (isDark ? const Color(0xFF6DD5A0) : const Color(0xFF1B7A4B))
        : (isDark ? const Color(0xFFFFC291) : AppTheme.softOrangeDeep);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: item.isUrgent
                          ? AppTheme.softOrangeTint
                          : colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _categoryIcon(item.category),
                      color: item.isUrgent
                          ? AppTheme.softOrangeDeep
                          : colorScheme.onPrimaryContainer,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.category,
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.isResolved
                              ? Icons.check_circle_rounded
                              : Icons.schedule_rounded,
                          size: 13,
                          color: badgeFg,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item.isResolved ? 'Reunited' : 'Active',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: badgeFg,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              const Divider(height: 1),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 15,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      item.location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item.timeAgo,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
