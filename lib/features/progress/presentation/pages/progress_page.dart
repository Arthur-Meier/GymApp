import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/calculations/domain/usecases/build_calculation_summary_use_case.dart';
import 'package:gym_app/features/progress/presentation/controllers/progress_controller.dart';
import 'package:gym_app/features/progress/presentation/widgets/weight_trend_chart.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_button.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_loading_indicator.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/app_text_field.dart';
import 'package:gym_app/shared/widgets/metric_tile.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class ProgressPage extends ConsumerWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(progressControllerProvider);
    final calculations = ref.watch(calculationSummaryProvider);

    if (state.isLoading) {
      return const Center(
        child: AppLoadingIndicator(label: 'Carregando evolucao corporal'),
      );
    }

    if (state.weightEntries.isEmpty) {
      return const AppEmptyState(
        title: 'Sem historico corporal ainda',
        description:
            'Registre seu peso e suas medidas para acompanhar tendencias reais no app.',
      );
    }

    final latestMeasurement = state.latestMeasurement;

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
                        title: 'Evolucao corporal',
                        subtitle:
                            'Peso, medidas e composicao numa leitura rapida e comparavel.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppResponsiveWrapGrid(
                        compactColumns: 1,
                        mediumColumns: 2,
                        expandedColumns: 4,
                        children: [
                          AppSurface(
                            child: MetricTile(
                              label: 'Peso atual',
                              value:
                                  '${state.latestWeight?.weightKg.toStringAsFixed(1) ?? '--'} kg',
                              caption: 'Ultimo registro',
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'Delta',
                              value:
                                  '${state.weightDelta >= 0 ? '+' : ''}${state.weightDelta.toStringAsFixed(1)} kg',
                              caption: 'Desde o inicio do periodo',
                              valueColor: state.weightDelta <= 0
                                  ? Theme.of(context).colorScheme.primary
                                  : null,
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'Gordura corporal',
                              value:
                                  '${latestMeasurement?.bodyFatPercentage.toStringAsFixed(1) ?? '--'}%',
                              caption: 'Ultima medicao',
                            ),
                          ),
                          AppSurface(
                            child: MetricTile(
                              label: 'IMC',
                              value: calculations == null
                                  ? '--'
                                  : calculations.bodyMassIndex.toStringAsFixed(1),
                              caption: 'Calculado automaticamente',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SectionHeading(
                              title: 'Tendencia de peso',
                              subtitle: 'Ultimos registros em ordem cronologica.',
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            SizedBox(
                              height: 240,
                              child: WeightTrendChart(entries: state.weightEntries),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppResponsiveWrapGrid(
                        compactColumns: 1,
                        mediumColumns: 2,
                        expandedColumns: 2,
                        children: [
                          AppButton(
                            label: 'Registrar peso',
                            onPressed: () => _showWeightSheet(context, ref),
                            icon: Icons.monitor_weight_outlined,
                          ),
                          AppButton(
                            label: 'Registrar medidas',
                            onPressed: () => _showMeasurementSheet(context, ref),
                            icon: Icons.straighten_rounded,
                            variant: AppButtonVariant.secondary,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      AppSurface(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SectionHeading(
                              title: 'Historico recente',
                              subtitle: 'Peso registrado manualmente no app.',
                            ),
                            const SizedBox(height: AppSpacing.md),
                            ...state.weightEntries.reversed.take(6).map(
                              (entry) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  '${entry.weightKg.toStringAsFixed(1)} kg',
                                ),
                                subtitle: Text(
                                  '${entry.date.day}/${entry.date.month}/${entry.date.year}',
                                ),
                                trailing:
                                    const Icon(Icons.chevron_right_rounded),
                              ),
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

Future<void> _showWeightSheet(BuildContext context, WidgetRef ref) async {
  final controller = TextEditingController();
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: controller,
                label: 'Peso atual (kg)',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  final parsed = double.tryParse(value?.replaceAll(',', '.') ?? '');
                  return parsed == null ? 'Digite um peso valido.' : null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'Salvar peso',
                onPressed: () async {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }
                  await ref.read(progressControllerProvider.notifier).addWeight(
                        double.parse(controller.text.replaceAll(',', '.')),
                      );
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

Future<void> _showMeasurementSheet(BuildContext context, WidgetRef ref) async {
  final waistController = TextEditingController();
  final chestController = TextEditingController();
  final hipsController = TextEditingController();
  final bodyFatController = TextEditingController();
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
                  controller: waistController,
                  label: 'Cintura (cm)',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: _numericValidator,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: chestController,
                  label: 'Peito (cm)',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: _numericValidator,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: hipsController,
                  label: 'Quadril (cm)',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: _numericValidator,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: bodyFatController,
                  label: 'Gordura corporal (%)',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: _numericValidator,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'Salvar medidas',
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    await ref.read(progressControllerProvider.notifier).addMeasurement(
                          waistCm: _parseDecimal(waistController.text),
                          chestCm: _parseDecimal(chestController.text),
                          hipsCm: _parseDecimal(hipsController.text),
                          bodyFatPercentage: _parseDecimal(bodyFatController.text),
                        );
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

double _parseDecimal(String input) {
  return double.parse(input.replaceAll(',', '.'));
}
