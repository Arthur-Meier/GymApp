import 'package:flutter/material.dart';

import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';

enum AppWindowSize {
  compact,
  medium,
  expanded,
}

class AppResponsiveSpec {
  const AppResponsiveSpec._({
    required this.windowSize,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.maxContentWidth,
  });

  factory AppResponsiveSpec.fromWidth(double width) {
    if (width >= 1100) {
      return const AppResponsiveSpec._(
        windowSize: AppWindowSize.expanded,
        horizontalPadding: AppSpacing.xxl,
        verticalPadding: AppSpacing.xl,
        maxContentWidth: 1120,
      );
    }

    if (width >= 700) {
      return const AppResponsiveSpec._(
        windowSize: AppWindowSize.medium,
        horizontalPadding: AppSpacing.xl,
        verticalPadding: AppSpacing.xl,
        maxContentWidth: 840,
      );
    }

    return const AppResponsiveSpec._(
      windowSize: AppWindowSize.compact,
      horizontalPadding: AppSpacing.md,
      verticalPadding: AppSpacing.lg,
      maxContentWidth: 680,
    );
  }

  final AppWindowSize windowSize;
  final double horizontalPadding;
  final double verticalPadding;
  final double maxContentWidth;

  bool get isCompact => windowSize == AppWindowSize.compact;
  bool get isMedium => windowSize == AppWindowSize.medium;
  bool get isExpanded => windowSize == AppWindowSize.expanded;
  bool get useNavigationRail => !isCompact;

  EdgeInsets pagePadding() {
    return EdgeInsets.fromLTRB(
      horizontalPadding,
      verticalPadding,
      horizontalPadding,
      verticalPadding,
    );
  }

  int columns({
    int compact = 1,
    int medium = 2,
    int expanded = 3,
  }) {
    return switch (windowSize) {
      AppWindowSize.compact => compact,
      AppWindowSize.medium => medium,
      AppWindowSize.expanded => expanded,
    };
  }
}

extension AppResponsiveContext on BuildContext {
  AppResponsiveSpec get responsive =>
      AppResponsiveSpec.fromWidth(MediaQuery.sizeOf(this).width);
}

class AppPageContent extends StatelessWidget {
  const AppPageContent({
    super.key,
    required this.child,
    this.maxWidth,
  });

  final Widget child;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final spec = context.responsive;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? spec.maxContentWidth,
        ),
        child: child,
      ),
    );
  }
}

class AppResponsiveWrapGrid extends StatelessWidget {
  const AppResponsiveWrapGrid({
    super.key,
    required this.children,
    this.spacing = AppSpacing.md,
    this.runSpacing = AppSpacing.md,
    this.compactColumns = 1,
    this.mediumColumns = 2,
    this.expandedColumns = 3,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final int compactColumns;
  final int mediumColumns;
  final int expandedColumns;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);
        final columns = spec.columns(
          compact: compactColumns,
          medium: mediumColumns,
          expanded: expandedColumns,
        );
        final safeWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : spec.maxContentWidth;
        final totalSpacing = spacing * (columns - 1);
        final itemWidth = columns <= 1
            ? safeWidth
            : (safeWidth - totalSpacing) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: runSpacing,
          children: [
            for (final child in children)
              SizedBox(
                width: itemWidth,
                child: child,
              ),
          ],
        );
      },
    );
  }
}
