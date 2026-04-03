import 'package:flutter/material.dart';

import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/design_system/tokens/app_radius.dart';
import 'package:gym_app/shared/design_system/tokens/app_shadows.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';

class AppSurface extends StatelessWidget {
  const AppSurface({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
    this.border,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final spec = context.responsive;
    final resolvedPadding = padding ??
        EdgeInsets.all(
          spec.isCompact ? AppSpacing.md : AppSpacing.lg,
        );

    return Container(
      padding: resolvedPadding,
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.surface,
        borderRadius: BorderRadius.circular(
          spec.isCompact ? AppRadius.sm : AppRadius.md,
        ),
        border: border,
        boxShadow: AppShadows.subtle,
      ),
      child: child,
    );
  }
}
