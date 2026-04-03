import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/exercises/domain/entities/exercise.dart';
import 'package:gym_app/features/exercises/presentation/controllers/exercises_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_loading_indicator.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';
import 'package:gym_app/shared/widgets/section_heading.dart';

class ExercisesPage extends ConsumerWidget {
  const ExercisesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(exercisesControllerProvider);
    final controller = ref.read(exercisesControllerProvider.notifier);

    if (state.isLoading) {
      return const Center(
        child: AppLoadingIndicator(label: 'Montando biblioteca de exercicios'),
      );
    }

    final exercises = state.filteredExercises;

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
                        title: 'Biblioteca de exercicios',
                        subtitle:
                            'Busque por musculo, equipamento ou dificuldade para adaptar seu treino.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      TextField(
                        onChanged: controller.setQuery,
                        decoration: const InputDecoration(
                          labelText: 'Buscar exercicio',
                          hintText: 'Ex.: supino, remada, agachamento',
                          prefixIcon: Icon(Icons.search_rounded),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ChoiceChip(
                              selected: state.selectedMuscleGroup == null,
                              label: const Text('Todos musculos'),
                              onSelected: (_) => controller.setMuscleGroup(null),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            ...MuscleGroup.values.map(
                              (group) => Padding(
                                padding: const EdgeInsets.only(right: AppSpacing.sm),
                                child: ChoiceChip(
                                  selected: state.selectedMuscleGroup == group,
                                  label: Text(group.label),
                                  onSelected: (_) => controller.setMuscleGroup(group),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ChoiceChip(
                              selected: state.selectedEquipment == null,
                              label: const Text('Todos equipamentos'),
                              onSelected: (_) => controller.setEquipment(null),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            ...EquipmentType.values.map(
                              (equipment) => Padding(
                                padding: const EdgeInsets.only(right: AppSpacing.sm),
                                child: ChoiceChip(
                                  selected: state.selectedEquipment == equipment,
                                  label: Text(equipment.label),
                                  onSelected: (_) => controller.setEquipment(equipment),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      if (exercises.isEmpty)
                        const AppEmptyState(
                          title: 'Nenhum exercicio encontrado',
                          description:
                              'Tente combinar outros filtros ou limpar a busca para ver mais opcoes.',
                        )
                      else
                        ...exercises.map(
                          (exercise) => Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.md),
                            child: AppSurface(
                              child: ListTile(
                                contentPadding: EdgeInsets.zero,
                                onTap: () => context.push('/exercises/${exercise.id}'),
                                title: Text(exercise.name),
                                subtitle: Text(
                                  '${exercise.primaryMuscleGroup.label} • ${exercise.requiredEquipment.label} • ${exercise.difficulty.label}',
                                ),
                                trailing: IconButton(
                                  onPressed: () =>
                                      controller.toggleFavorite(exercise.id),
                                  icon: Icon(
                                    exercise.isFavorite
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                  ),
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
