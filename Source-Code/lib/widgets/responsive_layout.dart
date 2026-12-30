import 'package:flutter/material.dart';

import '../themes/responsive.dart';

/// Builds different widget trees for compact, medium, and expanded Android screens.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.compact,
    this.medium,
    this.expanded,
  });

  final Widget compact;
  final Widget? medium;
  final Widget? expanded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = Responsive.sizeClassForWidth(constraints.maxWidth);
        switch (sizeClass) {
          case DeviceSizeClass.expanded:
            return expanded ?? medium ?? compact;
          case DeviceSizeClass.medium:
            return medium ?? compact;
          case DeviceSizeClass.compact:
            return compact;
        }
      },
    );
  }
}
