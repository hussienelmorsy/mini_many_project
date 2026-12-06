import 'package:flutter/widgets.dart';

abstract final class AppBreakpoints {
  static const double compact = 600;
  static const double expanded = 1024;
  static const double maxContentWidth = 1320;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compact;

  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= expanded;

  static int gridColumnsFor(double width) {
    if (width >= 1220) return 4;
    if (width >= 760) return 3;
    return 2;
  }
}
