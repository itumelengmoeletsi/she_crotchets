import 'package:frontend/features/yarn_stash/domain/entities/yarn_stash.dart';

class YarnStashModel extends YarnStash {
  const YarnStashModel({
    required super.id,
    required super.userId,
    required super.brand,
    required super.colorway,
    required super.weightClass,
    required super.fibreContent,
    required super.skeinCount,
  });

  factory YarnStashModel.fromJson(Map<String, dynamic> json) {
    return YarnStashModel(
      id: json['id'],
      userId: json['user_id'],
      brand: json['brand'],
      colorway: json['colorway'],
      weightClass: json['weight_class'],
      fibreContent: json['fibre_content'],
      skeinCount: json['skein_count'],
    );
  } 

  Map<String, dynamic> toCreateJson() {
    return {
      'brand': brand,
      'colorway': colorway,
      'weight_class': weightClass,
      'fibre_content': fibreContent,
      'skein_count': skeinCount,
    };
  }
}