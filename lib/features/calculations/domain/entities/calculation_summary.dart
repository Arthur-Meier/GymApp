import 'package:equatable/equatable.dart';

class CalculationSummary extends Equatable {
  const CalculationSummary({
    required this.bodyMassIndex,
    required this.basalMetabolicRate,
    required this.totalDailyEnergyExpenditure,
    required this.calorieTarget,
    required this.waterLiters,
    required this.proteinGrams,
    required this.carbohydrateGrams,
    required this.fatGrams,
  });

  final double bodyMassIndex;
  final double basalMetabolicRate;
  final double totalDailyEnergyExpenditure;
  final double calorieTarget;
  final double waterLiters;
  final double proteinGrams;
  final double carbohydrateGrams;
  final double fatGrams;

  @override
  List<Object?> get props => [
        bodyMassIndex,
        basalMetabolicRate,
        totalDailyEnergyExpenditure,
        calorieTarget,
        waterLiters,
        proteinGrams,
        carbohydrateGrams,
        fatGrams,
      ];
}
