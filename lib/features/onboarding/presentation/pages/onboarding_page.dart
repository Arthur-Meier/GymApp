import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_button.dart';
import 'package:gym_app/shared/widgets/app_chip_group.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/app_text_field.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final TextEditingController _restrictionsController;

  @override
  void initState() {
    super.initState();
    final draft = ref.read(onboardingControllerProvider).draft;
    _restrictionsController = TextEditingController(
      text: draft.physicalRestrictions,
    );
  }

  @override
  void dispose() {
    _restrictionsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final failure = await ref.read(onboardingControllerProvider.notifier).submit();

    if (!mounted || failure == null) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(failure.message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

            return Padding(
              padding: spec.pagePadding(),
              child: AppPageContent(
                maxWidth: 720,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vamos montar seu ponto de partida.',
                      style: theme.textTheme.displaySmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Respondendo rapido, voce ja entra com treino, metricas e metas mais uteis.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: (state.currentStep + 1) / OnboardingState.totalSteps,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Etapa ${state.currentStep + 1} de ${OnboardingState.totalSteps}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 280),
                        child: _OnboardingStepContent(
                          key: ValueKey(state.currentStep),
                          stepIndex: state.currentStep,
                          state: state,
                          controller: controller,
                          restrictionsController: _restrictionsController,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppResponsiveWrapGrid(
                      compactColumns: state.currentStep > 0 ? 2 : 1,
                      mediumColumns: state.currentStep > 0 ? 2 : 1,
                      expandedColumns: state.currentStep > 0 ? 2 : 1,
                      children: [
                        if (state.currentStep > 0)
                          AppButton(
                            label: 'Voltar',
                            onPressed: controller.previousStep,
                            variant: AppButtonVariant.secondary,
                          ),
                        AppButton(
                          label: state.isLastStep ? 'Finalizar setup' : 'Continuar',
                          onPressed: state.isLastStep ? _submit : controller.nextStep,
                          isLoading: state.isSubmitting,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _OnboardingStepContent extends StatelessWidget {
  const _OnboardingStepContent({
    required super.key,
    required this.stepIndex,
    required this.state,
    required this.controller,
    required this.restrictionsController,
  });

  final int stepIndex;
  final OnboardingState state;
  final OnboardingController controller;
  final TextEditingController restrictionsController;

  @override
  Widget build(BuildContext context) {
    switch (stepIndex) {
      case 0:
        return _GoalStep(state: state, controller: controller);
      case 1:
        return _RoutineStep(state: state, controller: controller);
      case 2:
        return _BodyMetricsStep(state: state, controller: controller);
      default:
        return _PreferencesStep(
          state: state,
          controller: controller,
          restrictionsController: restrictionsController,
        );
    }
  }
}

class _GoalStep extends StatelessWidget {
  const _GoalStep({
    required this.state,
    required this.controller,
  });

  final OnboardingState state;
  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return AppSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Objetivo e nivel', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Isso ajusta o tom do treino, a progressao e os calculos de calorias.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppChipGroup<FitnessGoal>(
            options: FitnessGoal.values
                .map((goal) => ChipOption(value: goal, label: goal.label))
                .toList(),
            selectedValues: {state.draft.primaryGoal},
            onChanged: controller.updateGoal,
          ),
          const SizedBox(height: AppSpacing.xl),
          AppChipGroup<ExperienceLevel>(
            options: ExperienceLevel.values
                .map((level) => ChipOption(value: level, label: level.label))
                .toList(),
            selectedValues: {state.draft.experienceLevel},
            onChanged: controller.updateExperience,
          ),
        ],
      ),
    );
  }
}

class _RoutineStep extends StatelessWidget {
  const _RoutineStep({
    required this.state,
    required this.controller,
  });

  final OnboardingState state;
  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final draft = state.draft;

    return AppSurface(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Rotina real de treino', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Preferimos um plano viavel no seu dia a dia em vez de uma rotina perfeita no papel.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Dias por semana: ${draft.trainingDaysPerWeek}'),
            Slider(
              value: draft.trainingDaysPerWeek.toDouble(),
              min: 2,
              max: 7,
              divisions: 5,
              label: '${draft.trainingDaysPerWeek} dias',
              onChanged: (value) => controller.updateTrainingDays(value.round()),
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Duracao media: ${draft.workoutDurationMinutes} min'),
            Slider(
              value: draft.workoutDurationMinutes.toDouble(),
              min: 30,
              max: 120,
              divisions: 6,
              label: '${draft.workoutDurationMinutes} min',
              onChanged: (value) => controller.updateWorkoutDuration(value.round()),
            ),
            const SizedBox(height: AppSpacing.md),
            AppChipGroup<WorkoutLocation>(
              options: WorkoutLocation.values
                  .map((item) => ChipOption(value: item, label: item.label))
                  .toList(),
              selectedValues: {draft.workoutLocation},
              onChanged: controller.updateWorkoutLocation,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text('Equipamentos disponiveis'),
            const SizedBox(height: AppSpacing.sm),
            AppChipGroup<EquipmentType>(
              options: EquipmentType.values
                  .map((item) => ChipOption(value: item, label: item.label))
                  .toList(),
              selectedValues: draft.availableEquipment,
              onChanged: controller.toggleEquipment,
              multiSelect: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _BodyMetricsStep extends StatelessWidget {
  const _BodyMetricsStep({
    required this.state,
    required this.controller,
  });

  final OnboardingState state;
  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final draft = state.draft;

    return AppSurface(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Metricas iniciais', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Esses dados alimentam IMC, TMB, GET, hidratacao e metas nutricionais.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppChipGroup<BiologicalSex>(
              options: BiologicalSex.values
                  .map((item) => ChipOption(value: item, label: item.label))
                  .toList(),
              selectedValues: {draft.sex},
              onChanged: controller.updateSex,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text('Peso atual: ${draft.currentWeightKg.toStringAsFixed(1)} kg'),
            Slider(
              value: draft.currentWeightKg,
              min: 40,
              max: 160,
              divisions: 120,
              label: '${draft.currentWeightKg.toStringAsFixed(1)} kg',
              onChanged: controller.updateWeight,
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Altura: ${draft.heightCm.toStringAsFixed(0)} cm'),
            Slider(
              value: draft.heightCm,
              min: 140,
              max: 220,
              divisions: 80,
              label: '${draft.heightCm.toStringAsFixed(0)} cm',
              onChanged: controller.updateHeight,
            ),
          ],
        ),
      ),
    );
  }
}

class _PreferencesStep extends StatelessWidget {
  const _PreferencesStep({
    required this.state,
    required this.controller,
    required this.restrictionsController,
  });

  final OnboardingState state;
  final OnboardingController controller;
  final TextEditingController restrictionsController;

  static const _preferenceOptions = [
    'Treinos curtos',
    'Carga progressiva',
    'Mais cardio',
    'Mais mobilidade',
    'Baixo impacto',
  ];

  @override
  Widget build(BuildContext context) {
    final draft = state.draft;

    return AppSurface(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Preferencias e recuperacao',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: draft.interestedInNutrition,
              title: const Text('Quero acompanhamento de nutricao'),
              onChanged: controller.toggleNutritionInterest,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: draft.interestedInProgress,
              title: const Text('Quero acompanhar evolucao corporal'),
              onChanged: controller.toggleProgressInterest,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              value: draft.notificationsEnabled,
              title: const Text('Receber lembretes e alertas'),
              onChanged: controller.toggleNotifications,
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Preferencias de treino'),
            const SizedBox(height: AppSpacing.sm),
            AppChipGroup<String>(
              options: _preferenceOptions
                  .map((item) => ChipOption(value: item, label: item))
                  .toList(),
              selectedValues: draft.trainingPreferences,
              onChanged: controller.togglePreference,
              multiSelect: true,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppTextField(
              controller: restrictionsController,
              label: 'Limitacoes fisicas ou dores recorrentes',
              hintText: 'Ex.: joelho esquerdo, lombar, ombro direito',
              maxLines: 3,
              onChanged: controller.updateRestrictions,
            ),
          ],
        ),
      ),
    );
  }
}
