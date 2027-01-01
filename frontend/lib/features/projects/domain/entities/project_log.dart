import 'package:equatable/equatable.dart';

class ProjectLog extends Equatable{
  final int id;
  final int projectId;
  final int? rowNumber;
  final String? noteText;
  final String? photoUrl;
  final DateTime loggedAt;

  const ProjectLog({
    required this.id,
    required this.projectId,
    this.rowNumber,
    this.noteText,
    this.photoUrl,
    required this.loggedAt
  });

  @override List<Object?> get props => [
    id,
    projectId,
    rowNumber,
    noteText,
    photoUrl,
    loggedAt,
  ];
}