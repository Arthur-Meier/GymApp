import 'package:flutter/material.dart';

import 'package:gym_app/shared/design_system/tokens/app_colors.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final spec = context.responsive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: spec.isCompact ? 64 : 72,
          height: spec.isCompact ? 64 : 72,
          decoration: BoxDecoration(
            color: AppColors.lime,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.fitness_center_rounded,
            color: AppColors.graphite,
            size: 32,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          title,
          style: spec.isCompact ? textTheme.displaySmall : textTheme.displayMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(subtitle, style: textTheme.bodyLarge),
      ],
    );
  }
}
