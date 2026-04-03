import 'package:flutter/material.dart';

import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';

class ChipOption<T> {
  const ChipOption({
    required this.value,
    required this.label,
    this.icon,
  });

  final T value;
  final String label;
  final IconData? icon;
}

class AppChipGroup<T> extends StatelessWidget {
  const AppChipGroup({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onChanged,
    this.multiSelect = false,
  });

  final List<ChipOption<T>> options;
  final Set<T> selectedValues;
  final ValueChanged<T> onChanged;
  final bool multiSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: options.map((option) {
        final isSelected = selectedValues.contains(option.value);

        return ChoiceChip(
          selected: isSelected,
          showCheckmark: multiSelect,
          avatar: option.icon == null ? null : Icon(option.icon, size: 18),
          label: Text(option.label),
          onSelected: (_) => onChanged(option.value),
        );
      }).toList(),
    );
  }
}
