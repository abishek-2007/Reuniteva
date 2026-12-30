import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

/// Navy blue rounded hero banner with a soft orange accent pill and action button.
class HeroBanner extends StatelessWidget {
  const HeroBanner({
    super.key,
    required this.onCreateReport,
  });

  final VoidCallback onCreateReport;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.navy, AppTheme.navyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.navy.withValues(alpha: 0.16),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.softOrange.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.softOrange.withValues(alpha: 0.55),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified_rounded,
                  size: 14,
                  color: AppTheme.softOrange,
                ),
                SizedBox(width: 6),
                Text(
                  'Trusted Community Network',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.softOrange,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Reconnect what matters most',
            style: textTheme.headlineSmall?.copyWith(
              color: AppTheme.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Report lost or found items, pets, and people with fast, verified local alerts.',
            style: textTheme.bodyMedium?.copyWith(
              color: AppTheme.white.withValues(alpha: 0.82),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: onCreateReport,
                icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
                label: const Text('Report Now'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.white,
                  side: BorderSide(
                    color: AppTheme.white.withValues(alpha: 0.35),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.explore_outlined, size: 18),
                label: const Text('Explore Map'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
