import 'package:flutter/material.dart';

import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';

class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.valueColor,
  });

  final String label;
  final String value;
  final String? caption;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final spec = context.responsive;
    final valueStyle = (spec.isCompact
            ? textTheme.titleLarge
            : textTheme.headlineSmall)
        ?.copyWith(color: valueColor);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.bodySmall),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: valueStyle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (caption != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(caption!, style: textTheme.bodySmall),
        ],
      ],
    );
  }
}
