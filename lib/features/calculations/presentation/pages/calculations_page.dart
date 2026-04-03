import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/calculations/domain/usecases/build_calculation_summary_use_case.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/metric_tile.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class CalculationsPage extends ConsumerWidget {
  const CalculationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(calculationSummaryProvider);

    if (summary == null) {
      return const AppEmptyState(
        title: 'Sem dados suficientes',
        description:
            'Complete seu perfil inicial para liberar IMC, TMB, GET e metas de macros.',
      );
    }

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
                        title: 'Calculos de base',
                        subtitle:
                            'Indicadores-chave para orientar treino, nutricao e hidratacao.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppResponsiveWrapGrid(
                        compactColumns: 1,
                        mediumColumns: 2,
                        expandedColumns: 4,
                        children: [
                          AppSurface(
                            child: MetricTile(
                              label: 'IMC',
                              value: summary.bodyMassIndex.toStringAsFixed(1),
                              caption: 'Peso / altura²',
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'TMB',
                              value:
                                  '${summary.basalMetabolicRate.toStringAsFixed(0)} kcal',
                              caption: 'Mifflin-St Jeor',
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'GET',
                              value:
                                  '${summary.totalDailyEnergyExpenditure.toStringAsFixed(0)} kcal',
                              caption: 'Gasto diario estimado',
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'Agua',
                              value: '${summary.waterLiters.toStringAsFixed(1)} L',
                              caption: 'Meta diaria sugerida',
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
                              'Meta calorica',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              '${summary.calorieTarget.toStringAsFixed(0)} kcal por dia',
                              style: Theme.of(context).textTheme.displaySmall,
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
                              'Macros sugeridos',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            AppResponsiveWrapGrid(
                              compactColumns: 1,
                              mediumColumns: 3,
                              expandedColumns: 3,
                              children: [
                                MetricTile(
                                  label: 'Proteina',
                                  value: '${summary.proteinGrams.toStringAsFixed(0)} g',
                                  caption: 'Apoio a recuperacao',
                                ),
                                MetricTile(
                                  label: 'Carboidrato',
                                  value:
                                      '${summary.carbohydrateGrams.toStringAsFixed(0)} g',
                                  caption: 'Energia e performance',
                                ),
                                MetricTile(
                                  label: 'Gordura',
                                  value: '${summary.fatGrams.toStringAsFixed(0)} g',
                                  caption: 'Hormonal e saciedade',
                                ),
                              ],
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
