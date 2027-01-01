import 'package:frontend/features/projects/domain/entities/project_log.dart';

class ProjectLogModel extends ProjectLog{
  const ProjectLogModel({
    required super.id,
    required super.projectId,
    super.rowNumber,
    super.noteText,
    super.photoUrl,
    required super.loggedAt,
  });

  factory ProjectLogModel.fromJson(Map<String, dynamic> json) {
    return ProjectLogModel(
      id: json['id'],
      projectId: json['project_id'],
      rowNumber: json['row_number'],
      noteText: json['note_text'],
      photoUrl: json['photo_url'],
      loggedAt: json['logged_at'],
    );
  }

  Map<String, dynamic> toCreateJson() {
    return {
      'id': id,
      'project_id': projectId,
      'row_number': rowNumber,
      'note_text': noteText,
      'photo_url': photoUrl,
      'logged_at': loggedAt,
    };
  }
}