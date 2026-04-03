import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/habits/presentation/controllers/habits_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_loading_indicator.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/metric_tile.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class HabitsPage extends ConsumerWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(habitsControllerProvider);
    final controller = ref.read(habitsControllerProvider.notifier);

    if (state.isLoading) {
      return const Center(
        child: AppLoadingIndicator(label: 'Carregando habitos'),
      );
    }

    final today = state.today;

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
                        title: 'Habitos e consistencia',
                        subtitle:
                            'Agua, sono e treino tratados como parte do mesmo sistema.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppResponsiveWrapGrid(
                        compactColumns: 1,
                        mediumColumns: 2,
                        expandedColumns: 2,
                        children: [
                          AppSurface(
                            child: MetricTile(
                              label: 'Aderencia semanal',
                              value:
                                  '${(state.weeklyAdherence * 100).toStringAsFixed(0)}%',
                              caption: 'Media dos ultimos 7 dias',
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'Treino hoje',
                              value: today.workoutCompleted ? 'Feito' : 'Pendente',
                              caption: 'Marcacao diaria',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Agua',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              '${today.waterLiters.toStringAsFixed(1)} L de ${today.waterGoalLiters.toStringAsFixed(1)} L',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Slider(
                              value: today.waterLiters.clamp(0, 5),
                              max: 5,
                              divisions: 20,
                              label: '${today.waterLiters.toStringAsFixed(1)} L',
                              onChanged: controller.updateWater,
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
                              'Sono',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              '${today.sleepHours.toStringAsFixed(1)} h de ${today.sleepGoalHours.toStringAsFixed(1)} h',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Slider(
                              value: today.sleepHours.clamp(0, 10),
                              max: 10,
                              divisions: 20,
                              label: '${today.sleepHours.toStringAsFixed(1)} h',
                              onChanged: controller.updateSleep,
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
                              'Checklist diario',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              value: today.workoutCompleted,
                              title: const Text('Treino concluido'),
                              onChanged: controller.markWorkoutCompleted,
                            ),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              value: today.nutritionCompleted,
                              title: const Text('Alimentacao dentro do plano'),
                              onChanged: controller.updateNutrition,
                            ),
                          ],
                        ),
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
