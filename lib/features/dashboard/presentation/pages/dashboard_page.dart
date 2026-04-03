import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/features/dashboard/domain/usecases/build_dashboard_overview_use_case.dart';
import 'package:gym_app/features/progress/presentation/widgets/weight_trend_chart.dart';
import 'package:gym_app/features/workout/presentation/controllers/workouts_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_colors.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_loading_indicator.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/metric_tile.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(dashboardOverviewProvider);
    final workoutsState = ref.watch(workoutsControllerProvider);

    if (overview == null || workoutsState.isLoading) {
      return const Center(
        child: AppLoadingIndicator(label: 'Carregando visao do dia'),
      );
    }

    final todayWorkout = overview.todayWorkout;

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
                      Text(
                        'Ola, ${overview.user.firstName}',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Seu dia esta organizado para progredir sem perder tempo.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppSurface(
                        backgroundColor: AppColors.charcoal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            spec.isCompact
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _UserBadge(initials: overview.user.initials),
                                      const SizedBox(height: AppSpacing.md),
                                      Text(
                                        todayWorkout?.name ?? 'Dia livre ou recuperacao',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall
                                            ?.copyWith(color: Colors.white),
                                      ),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      _UserBadge(initials: overview.user.initials),
                                      const SizedBox(width: AppSpacing.md),
                                      Expanded(
                                        child: Text(
                                          todayWorkout?.name ??
                                              'Dia livre ou recuperacao',
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineSmall
                                              ?.copyWith(color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                            const SizedBox(height: AppSpacing.lg),
                            AppResponsiveWrapGrid(
                              compactColumns: 1,
                              mediumColumns: 3,
                              expandedColumns: 3,
                              children: [
                                MetricTile(
                                  label: 'Streak',
                                  value: '${overview.trainingStreak} dias',
                                  caption: 'Constancia recente',
                                  valueColor: AppColors.lime,
                                ),
                                MetricTile(
                                  label: 'Agua',
                                  value:
                                      '${overview.todayHabits.waterLiters.toStringAsFixed(1)} L',
                                  caption: 'Hoje',
                                  valueColor: Colors.white,
                                ),
                                MetricTile(
                                  label: 'Calorias',
                                  value: overview.calculationSummary.calorieTarget
                                      .toStringAsFixed(0),
                                  caption: 'Meta diaria',
                                  valueColor: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      if (todayWorkout != null)
                        AppSurface(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionHeading(
                                title: 'Treino do dia',
                                subtitle: 'Acesso rapido para entrar em execucao.',
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                todayWorkout.focus,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                '${todayWorkout.exercises.length} exercicios • ${todayWorkout.estimatedDurationMinutes} min',
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              FilledButton.icon(
                                onPressed: () => context.push(
                                  '/workouts/${workoutsState.plans.first.id}/${todayWorkout.id}/execute',
                                ),
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: const Text('Iniciar treino'),
                              ),
                            ],
                          ),
                        )
                      else
                        const AppEmptyState(
                          title: 'Nenhum treino para hoje',
                          description:
                              'Use um dos seus planos ou ajuste a divisao semanal para preencher o dia.',
                        ),
                      const SizedBox(height: AppSpacing.xl),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SectionHeading(
                              title: 'Tendencia recente',
                              subtitle: 'Seu peso nas ultimas semanas.',
                            ),
                            const SizedBox(height: AppSpacing.md),
                            SizedBox(
                              height: 180,
                              child:
                                  WeightTrendChart(entries: overview.recentWeights),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionHeading(
                        title: 'Atalhos rapidos',
                        subtitle: 'Fluxos uteis durante o dia.',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.md,
                        children: [
                          _QuickActionChip(
                            label: 'Habitos',
                            icon: Icons.water_drop_outlined,
                            onTap: () => context.push('/settings/habits'),
                          ),
                          _QuickActionChip(
                            label: 'Calculos',
                            icon: Icons.calculate_outlined,
                            onTap: () => context.push('/settings/calculations'),
                          ),
                          _QuickActionChip(
                            label: 'Configuracoes',
                            icon: Icons.tune_rounded,
                            onTap: () => context.go('/settings'),
                          ),
                        ],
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

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onTap,
    );
  }
}

class _UserBadge extends StatelessWidget {
  const _UserBadge({
    required this.initials,
  });

  final String initials;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 26,
      backgroundColor: AppColors.lime,
      child: Text(
        initials,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.graphite,
            ),
      ),
    );
  }
}
