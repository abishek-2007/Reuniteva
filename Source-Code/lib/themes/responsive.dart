import 'package:flutter/material.dart';

/// Window size classes aligned with Android Material 3 adaptive breakpoints.
enum DeviceSizeClass { compact, medium, expanded }

/// Responsive layout helpers for Android phones, foldables, and tablets.
class Responsive {
  Responsive._();

  static const double mediumBreakpoint = 600;
  static const double expandedBreakpoint = 840;

  static DeviceSizeClass sizeClassOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return sizeClassForWidth(width);
  }

  static DeviceSizeClass sizeClassForWidth(double width) {
    if (width >= expandedBreakpoint) return DeviceSizeClass.expanded;
    if (width >= mediumBreakpoint) return DeviceSizeClass.medium;
    return DeviceSizeClass.compact;
  }

  static bool isCompact(BuildContext context) =>
      sizeClassOf(context) == DeviceSizeClass.compact;

  static bool isMedium(BuildContext context) =>
      sizeClassOf(context) == DeviceSizeClass.medium;

  static bool isExpanded(BuildContext context) =>
      sizeClassOf(context) == DeviceSizeClass.expanded;

  static EdgeInsets screenPadding(BuildContext context) {
    switch (sizeClassOf(context)) {
      case DeviceSizeClass.compact:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
      case DeviceSizeClass.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
      case DeviceSizeClass.expanded:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 20);
    }
  }

  static int gridColumnsForWidth(double width) {
    if (width >= expandedBreakpoint) return 3;
    if (width >= mediumBreakpoint) return 2;
    return 1;
  }
}
