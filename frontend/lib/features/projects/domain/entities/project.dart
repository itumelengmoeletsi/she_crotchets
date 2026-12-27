import 'package:equatable/equatable.dart';

class Project extends Equatable {
  final int id;
  final String title;
  final String status;
  final int currentRow;
  final int targetRow;
  final String hookSize;
  final int? timerSeconds;
  final int userId;

  const Project({
    required this.id,
    required this.title,
    required this.status,
    required this.currentRow,
    required this.targetRow,
    required this.hookSize,
    this.timerSeconds,
    required this.userId
  });

  @override List<Object?> get props => [
    id,
    title,
    status,
    currentRow,
    targetRow,
    hookSize,
    timerSeconds,
    userId
  ];
}