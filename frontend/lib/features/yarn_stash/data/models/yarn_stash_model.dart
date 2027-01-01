import 'package:frontend/features/yarn_stash/domain/entities/yarn_stash.dart';

class YarnStashModel extends YarnStash {
  const YarnStashModel({
    required super.id,
    required super.userId,
    required super.brand,
    required super.colorway,
    required super.weightClass,
    required super.fiberContent,
    required super.skeinCount,
  });

  factory YarnStashModel.fromJson(Map<String, dynamic> json) {
    return YarnStashModel(
      id: json['id'],
      userId: json['user_id'],
      brand: json['brand'],
      colorway: json['color_way'],
      weightClass: json['weight_class'],
      fiberContent: json['fiber_content'],
      skeinCount: json['skein_count'],
    );
  } 

  Map<String, dynamic> toCreateJson() {
    return {
      'brand': brand,
      'colorway': colorway,
      'weight_class': weightClass,
      'fiber_content': fiberContent,
      'skein_count': skeinCount,
    };
  }
}