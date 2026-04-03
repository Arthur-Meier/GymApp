import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/presentation/controllers/session_controller.dart';
import 'package:gym_app/features/settings/domain/entities/app_settings.dart';
import 'package:gym_app/features/settings/presentation/controllers/settings_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_button.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/app_text_field.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final settingsState = ref.watch(settingsControllerProvider);
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final user = session.user;

    return LayoutBuilder(
      builder: (context, constraints) {
        final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: spec.pagePadding(),
              sliver: SliverToBoxAdapter(
                child: AppPageContent(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeading(
                        title: 'Perfil e preferencias',
                        subtitle:
                            'Ajuste identidade, visual e comportamento geral do app.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (user != null)
                        AppSurface(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              spec.isCompact
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 28,
                                          child: Text(user.initials),
                                        ),
                                        const SizedBox(height: AppSpacing.md),
                                        Text(
                                          user.fullName,
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineSmall,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(user.email),
                                        const SizedBox(height: AppSpacing.md),
                                        TextButton(
                                          onPressed: () => _showEditProfileSheet(
                                            context,
                                            ref,
                                            user,
                                          ),
                                          child: const Text('Editar'),
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 28,
                                          child: Text(user.initials),
                                        ),
                                        const SizedBox(width: AppSpacing.md),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                user.fullName,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineSmall,
                                              ),
                                              const SizedBox(height: 4),
                                              Text(user.email),
                                            ],
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () => _showEditProfileSheet(
                                            context,
                                            ref,
                                            user,
                                          ),
                                          child: const Text('Editar'),
                                        ),
                                      ],
                                    ),
                              const SizedBox(height: AppSpacing.lg),
                              AppResponsiveWrapGrid(
                                compactColumns: 1,
                                mediumColumns: 3,
                                expandedColumns: 3,
                                children: [
                                  Text(
                                    '${user.heightCm.toStringAsFixed(0)} cm',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  Text(
                                    '${user.currentWeightKg.toStringAsFixed(1)} kg',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  Text(
                                    user.primaryGoal.label,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: AppSpacing.xl),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tema',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: ThemePreference.values.map((option) {
                                return ChoiceChip(
                                  selected:
                                      settingsState.settings.themePreference ==
                                          option,
                                  label: Text(option.label),
                                  onSelected: (_) => settingsController
                                      .updateThemePreference(option),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Unidades',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children:
                                  MeasurementSystem.values.map((option) {
                                return ChoiceChip(
                                  selected: settingsState
                                          .settings.measurementSystem ==
                                      option,
                                  label: Text(option.label),
                                  onSelected: (_) => settingsController
                                      .updateMeasurementSystem(option),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              value: settingsState.settings.notificationsEnabled,
                              title: const Text('Notificacoes'),
                              onChanged: settingsController.updateNotifications,
                            ),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              value: settingsState.settings.analyticsEnabled,
                              title:
                                  const Text('Analytics preparado para integracao'),
                              onChanged: settingsController.updateAnalytics,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Atalhos',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Habitos'),
                              subtitle: const Text(
                                'Agua, sono e checklist diario',
                              ),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => context.push('/settings/habits'),
                            ),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Calculos'),
                              subtitle: const Text(
                                'IMC, TMB, GET, agua e macros',
                              ),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => context.push('/settings/calculations'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppButton(
                        label: 'Sair da conta',
                        onPressed: () async {
                          await ref.read(sessionControllerProvider.notifier).signOut();
                          if (context.mounted) {
                            context.go('/login');
                          }
                        },
                        variant: AppButtonVariant.secondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

Future<void> _showEditProfileSheet(
  BuildContext context,
  WidgetRef ref,
  UserProfile user,
) async {
  final firstNameController = TextEditingController(text: user.firstName);
  final lastNameController = TextEditingController(text: user.lastName);
  final heightController =
      TextEditingController(text: user.heightCm.toStringAsFixed(0));
  final weightController =
      TextEditingController(text: user.currentWeightKg.toStringAsFixed(1));
  final formKey = GlobalKey<FormState>();

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.xl,
          AppSpacing.xl,
          MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
        ),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppTextField(
                  controller: firstNameController,
                  label: 'Nome',
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? 'Informe o nome.'
                          : null,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: lastNameController,
                  label: 'Sobrenome',
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Informe o sobrenome.'
                      : null,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: heightController,
                  label: 'Altura (cm)',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: _numericValidator,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: weightController,
                  label: 'Peso atual (kg)',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: _numericValidator,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'Salvar perfil',
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    final updatedUser = user.copyWith(
                      firstName: firstNameController.text.trim(),
                      lastName: lastNameController.text.trim(),
                      heightCm: double.parse(
                        heightController.text.replaceAll(',', '.'),
                      ),
                      currentWeightKg: double.parse(
                        weightController.text.replaceAll(',', '.'),
                      ),
                    );
                    await ref
                        .read(sessionControllerProvider.notifier)
                        .updateProfile(updatedUser);

                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

String? _numericValidator(String? value) {
  final parsed = double.tryParse(value?.replaceAll(',', '.') ?? '');
  return parsed == null ? 'Digite um valor valido.' : null;
}
