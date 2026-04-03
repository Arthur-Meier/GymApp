import 'package:gym_app/features/progress/domain/entities/body_measurement_entry.dart';

class BodyMeasurementEntryModel {
  const BodyMeasurementEntryModel({
    required this.id,
    required this.date,
    required this.waistCm,
    required this.chestCm,
    required this.hipsCm,
    required this.bodyFatPercentage,
  });

  final String id;
  final DateTime date;
  final double waistCm;
  final double chestCm;
  final double hipsCm;
  final double bodyFatPercentage;

  factory BodyMeasurementEntryModel.fromDomain(BodyMeasurementEntry entry) {
    return BodyMeasurementEntryModel(
      id: entry.id,
      date: entry.date,
      waistCm: entry.waistCm,
      chestCm: entry.chestCm,
      hipsCm: entry.hipsCm,
      bodyFatPercentage: entry.bodyFatPercentage,
    );
  }

  factory BodyMeasurementEntryModel.fromJson(Map<String, dynamic> json) {
    return BodyMeasurementEntryModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      waistCm: (json['waistCm'] as num).toDouble(),
      chestCm: (json['chestCm'] as num).toDouble(),
      hipsCm: (json['hipsCm'] as num).toDouble(),
      bodyFatPercentage: (json['bodyFatPercentage'] as num).toDouble(),
    );
  }

  BodyMeasurementEntry toDomain() {
    return BodyMeasurementEntry(
      id: id,
      date: date,
      waistCm: waistCm,
      chestCm: chestCm,
      hipsCm: hipsCm,
      bodyFatPercentage: bodyFatPercentage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'waistCm': waistCm,
      'chestCm': chestCm,
      'hipsCm': hipsCm,
      'bodyFatPercentage': bodyFatPercentage,
    };
  }
}
