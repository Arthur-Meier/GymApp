import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/exercises/presentation/controllers/exercises_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';

class ExerciseDetailsPage extends ConsumerWidget {
  const ExerciseDetailsPage({
    super.key,
    required this.exerciseId,
  });

  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercise = ref
        .watch(exercisesControllerProvider)
        .exercises
        .where((item) => item.id == exerciseId)
        .firstOrNull;

    if (exercise == null) {
      return const Scaffold(
        body: Center(
          child: AppEmptyState(
            title: 'Exercicio nao encontrado',
            description: 'Tente voltar para a biblioteca e buscar novamente.',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(exercise.name),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

          return SingleChildScrollView(
            padding: spec.pagePadding(),
            child: AppPageContent(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppSurface(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${exercise.primaryMuscleGroup.label} • ${exercise.requiredEquipment.label}',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          exercise.description,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(exercise.execution),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppSurface(
                    child: _DetailsSection(
                      title: 'Erros comuns',
                      items: exercise.commonMistakes,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppSurface(
                    child: _DetailsSection(
                      title: 'Variacoes',
                      items: exercise.variations,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppSurface(
                    child: _DetailsSection(
                      title: 'Substituicoes',
                      items: exercise.substitutions,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DetailsSection extends StatelessWidget {
  const _DetailsSection({
    required this.title,
    required this.items,
  });

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.md),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• '),
                Expanded(child: Text(item)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
