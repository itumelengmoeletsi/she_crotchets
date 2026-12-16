import 'package:frontend/features/projects/domain/entities/project.dart';

class ProjectModel extends Project {
  const ProjectModel({
    required super.id,
    required super.title,
    required super.status,
    required super.rowCount,
    required super.hookSize,
    required super.timerSeconds, 
    required super.userId
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'],
      title: json['title'],
      status: json['status'],
      rowCount: json['row_count'],
      hookSize: (json['hook_size'] as num?)!.toDouble(),
      timerSeconds: json['timer_seconds'],
      userId: json['user_id']
    );
  }

  Map<String, dynamic> toCreateJson() { // match this with schema ProjectCreate
    return {
      'title': title,
      'status': status,
      'row_count': rowCount,
      'hook_size': hookSize,
      'timer_seconds': timerSeconds
    };
  }
}