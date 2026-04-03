import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/presentation/controllers/session_controller.dart';
import 'package:gym_app/features/calculations/domain/entities/calculation_summary.dart';
import 'package:gym_app/features/calculations/domain/services/body_calculations_service.dart';

final calculationSummaryProvider = Provider<CalculationSummary?>((ref) {
  final user = ref.watch(sessionControllerProvider).user;
  if (user == null) {
    return null;
  }

  return const BuildCalculationSummaryUseCase(
    BodyCalculationsService(),
  ).call(user);
});

class BuildCalculationSummaryUseCase {
  const BuildCalculationSummaryUseCase(this._service);

  final BodyCalculationsService _service;

  CalculationSummary call(UserProfile user) => _service.buildSummary(user);
}
