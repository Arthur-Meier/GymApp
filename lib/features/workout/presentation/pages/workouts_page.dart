import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/features/workout/presentation/controllers/workouts_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_button.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_loading_indicator.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/metric_tile.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class WorkoutsPage extends ConsumerWidget {
  const WorkoutsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(workoutsControllerProvider);

    if (state.isLoading) {
      return const Center(
        child: AppLoadingIndicator(label: 'Carregando treinos'),
      );
    }

    if (state.plans.isEmpty) {
      return const AppEmptyState(
        title: 'Nenhum plano disponivel',
        description:
            'Quando o plano estiver pronto ele aparece aqui com historico e execucao.',
      );
    }

    final todayWorkout = state.todayWorkout;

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
                        title: 'Treinos',
                        subtitle:
                            'Plano atual, treino do dia e historico de execucao num so fluxo.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SectionHeading(
                              title: 'Treino do dia',
                              subtitle:
                                  'Pensado para consulta rapida no inicio da sessao.',
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              todayWorkout?.name ?? 'Sem treino definido para hoje',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              todayWorkout?.focus ??
                                  'Ajuste seu plano para destravar o dia.',
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppResponsiveWrapGrid(
                              compactColumns: 1,
                              mediumColumns: 2,
                              expandedColumns: 2,
                              children: [
                                MetricTile(
                                  label: 'Duracao',
                                  value:
                                      '${todayWorkout?.estimatedDurationMinutes ?? 0} min',
                                ),
                                MetricTile(
                                  label: 'Streak',
                                  value: '${state.trainingStreak} dias',
                                ),
                              ],
                            ),
                            if (todayWorkout != null) ...[
                              const SizedBox(height: AppSpacing.lg),
                              AppButton(
                                label: 'Abrir treino de hoje',
                                icon: Icons.play_arrow_rounded,
                                onPressed: () => context.push(
                                  '/workouts/${state.plans.first.id}/${todayWorkout.id}/execute',
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionHeading(
                        title: 'Planos disponiveis',
                        subtitle: 'Escolha uma estrutura e acompanhe a progressao.',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ...state.plans.map(
                        (plan) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: AppSurface(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              onTap: () => context.push('/workouts/${plan.id}'),
                              title: Text(plan.title),
                              subtitle: Text(
                                '${plan.splitLabel} • ${plan.daysPerWeek} dias • ${plan.estimatedDurationMinutes} min',
                              ),
                              trailing: const Icon(Icons.chevron_right_rounded),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionHeading(
                        title: 'Historico recente',
                        subtitle: 'Ultimas sessoes concluidas.',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ...state.history.take(5).map(
                        (session) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: AppSurface(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text('${session.planTitle} • ${session.dayLabel}'),
                              subtitle: Text(
                                '${session.durationMinutes} min • ${session.totalVolumeKg.toStringAsFixed(0)} kg de volume',
                              ),
                              trailing: Text(
                                '${session.endedAt.day}/${session.endedAt.month}',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ),
                          ),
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
