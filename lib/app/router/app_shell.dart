import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:gym_app/shared/design_system/tokens/app_radius.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

        if (!spec.useNavigationRail) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onDestinationSelected,
              destinations: _destinations,
            ),
          );
        }

        final colorScheme = Theme.of(context).colorScheme;

        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(
                spec.isExpanded ? AppSpacing.lg : AppSpacing.md,
              ),
              child: Row(
                children: [
                  Container(
                    width: spec.isExpanded ? 252 : 96,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.sm,
                            AppSpacing.sm,
                            AppSpacing.sm,
                            AppSpacing.lg,
                          ),
                          child: Row(
                            mainAxisAlignment: spec.isExpanded
                                ? MainAxisAlignment.start
                                : MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.md,
                                  ),
                                ),
                                child: Icon(
                                  Icons.fitness_center_rounded,
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                              if (spec.isExpanded) ...[
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    'Gym App',
                                    style: Theme.of(context).textTheme.titleMedium,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        Expanded(
                          child: NavigationRail(
                            selectedIndex: navigationShell.currentIndex,
                            onDestinationSelected: _onDestinationSelected,
                            extended: spec.isExpanded,
                            labelType: spec.isExpanded
                                ? NavigationRailLabelType.none
                                : NavigationRailLabelType.all,
                            groupAlignment: -0.82,
                            destinations: _destinations
                                .map(
                                  (destination) => NavigationRailDestination(
                                    icon: destination.icon,
                                    selectedIcon: destination.selectedIcon,
                                    label: Text(destination.label),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: navigationShell,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

const _destinations = [
  NavigationDestination(
    icon: Icon(Icons.space_dashboard_outlined),
    selectedIcon: Icon(Icons.space_dashboard_rounded),
    label: 'Hoje',
  ),
  NavigationDestination(
    icon: Icon(Icons.fitness_center_outlined),
    selectedIcon: Icon(Icons.fitness_center_rounded),
    label: 'Treinos',
  ),
  NavigationDestination(
    icon: Icon(Icons.search_outlined),
    selectedIcon: Icon(Icons.search_rounded),
    label: 'Exercicios',
  ),
  NavigationDestination(
    icon: Icon(Icons.show_chart_rounded),
    selectedIcon: Icon(Icons.show_chart_rounded),
    label: 'Progresso',
  ),
  NavigationDestination(
    icon: Icon(Icons.person_outline_rounded),
    selectedIcon: Icon(Icons.person_rounded),
    label: 'Perfil',
  ),
];
