import 'package:frontend/features/projects/domain/entities/project.dart';

class ProjectModel extends Project {
  const ProjectModel({
    required super.id,
    required super.title,
    required super.status,
    required super.currentRow,
    required super.targetRow,
    required super.hookSize,
    required super.timerSeconds, 
    required super.userId
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'],
      title: json['title'],
      status: json['status'],
      currentRow: json['current_row'],
      targetRow: json['target_row'],
      hookSize: (json['hook_size']),
      timerSeconds: json['timer_seconds'],
      userId: json['user_id']
    );
  }

  Map<String, dynamic> toCreateJson() { // match this with schema ProjectCreate
    return {
      'title': title,
      'status': status,
      'current_row': currentRow,
      'target_row': targetRow,
      'hook_size': hookSize,
      'timer_seconds': timerSeconds
    };
  }
}