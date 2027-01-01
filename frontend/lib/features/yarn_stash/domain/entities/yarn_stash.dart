import 'package:equatable/equatable.dart';

class YarnStash extends Equatable {
  final int id;
  final int userId;
  final String brand;
  final String colorway;
  final String weightClass;
  final String fiberContent;
  final int skeinCount;

  const YarnStash ({
    required this.id,
    required this.userId,
    required this.brand,
    required this.colorway,
    required this.weightClass,
    required this.fiberContent,
    required this.skeinCount
  });

  @override List<Object?> get props => [
    id,
    userId,
    brand,
    colorway,
    weightClass,
    fiberContent,
    skeinCount
  ];
}