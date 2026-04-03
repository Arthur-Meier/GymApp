import 'package:gym_app/features/progress/domain/entities/weight_entry.dart';

class WeightEntryModel {
  const WeightEntryModel({
    required this.id,
    required this.date,
    required this.weightKg,
  });

  final String id;
  final DateTime date;
  final double weightKg;

  factory WeightEntryModel.fromDomain(WeightEntry entry) {
    return WeightEntryModel(
      id: entry.id,
      date: entry.date,
      weightKg: entry.weightKg,
    );
  }

  factory WeightEntryModel.fromJson(Map<String, dynamic> json) {
    return WeightEntryModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      weightKg: (json['weightKg'] as num).toDouble(),
    );
  }

  WeightEntry toDomain() {
    return WeightEntry(
      id: id,
      date: date,
      weightKg: weightKg,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'weightKg': weightKg,
    };
  }
}
