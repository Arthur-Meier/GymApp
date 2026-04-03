import 'package:equatable/equatable.dart';

class BodyMeasurementEntry extends Equatable {
  const BodyMeasurementEntry({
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

  @override
  List<Object?> get props => [
        id,
        date,
        waistCm,
        chestCm,
        hipsCm,
        bodyFatPercentage,
      ];
}
