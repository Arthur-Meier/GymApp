import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/features/workout/presentation/controllers/workouts_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';

class WorkoutPlanDetailsPage extends ConsumerWidget {
  const WorkoutPlanDetailsPage({
    super.key,
    required this.planId,
  });

  final String planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref
        .watch(workoutsControllerProvider)
        .plans
        .where((item) => item.id == planId)
        .firstOrNull;

    if (plan == null) {
      return const Scaffold(
        body: Center(
          child: AppEmptyState(
            title: 'Plano nao encontrado',
            description: 'Volte para a lista e escolha outro plano.',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(plan.title)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

          return ListView(
            padding: spec.pagePadding(),
            children: [
              AppPageContent(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSurface(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.description,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text('${plan.splitLabel} • ${plan.daysPerWeek} dias por semana'),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    ...plan.days.map(
                      (day) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: AppSurface(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              spec.isCompact
                                  ? Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          day.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineSmall,
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        Text(day.focus),
                                        const SizedBox(height: AppSpacing.md),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: TextButton.icon(
                                            onPressed: () => context.push(
                                              '/workouts/$planId/${day.id}/execute',
                                            ),
                                            icon: const Icon(Icons.play_arrow_rounded),
                                            label: const Text('Comecar'),
                                          ),
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                day.name,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineSmall,
                                              ),
                                              const SizedBox(height: AppSpacing.xs),
                                              Text(day.focus),
                                            ],
                                          ),
                                        ),
                                        TextButton.icon(
                                          onPressed: () => context.push(
                                            '/workouts/$planId/${day.id}/execute',
                                          ),
                                          icon: const Icon(Icons.play_arrow_rounded),
                                          label: const Text('Comecar'),
                                        ),
                                      ],
                                    ),
                              const SizedBox(height: AppSpacing.md),
                              ...day.exercises.map(
                                (exercise) => Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppSpacing.sm,
                                  ),
                                  child: spec.isCompact
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(exercise.name),
                                            const SizedBox(height: AppSpacing.xxs),
                                            Text(
                                              '${exercise.sets}x ${exercise.repRange}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                          ],
                                        )
                                      : Row(
                                          children: [
                                            Expanded(child: Text(exercise.name)),
                                            Text(
                                              '${exercise.sets}x ${exercise.repRange}',
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
