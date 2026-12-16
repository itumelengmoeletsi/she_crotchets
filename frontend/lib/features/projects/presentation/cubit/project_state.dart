import 'package:equatable/equatable.dart'; // overrides dart's default == operator and hashCode so 
// that two objects are compared by the values inside their fields rather than their memory addresses
import 'package:frontend/features/projects/domain/entities/project.dart';

abstract class ProjectState extends Equatable {
  const ProjectState();

  @override 
  List<Object?> get props => [];
}

class ProjectInitial extends ProjectState {
  const ProjectInitial();
}

class ProjectSubmitting extends ProjectState {
  const ProjectSubmitting();
}

class ProjectCreated extends ProjectState {
  final Project project;
  const ProjectCreated(this.project);

  @override 
  List<Object?> get props => [project];
}

class ProjectError extends ProjectState {
  final String message;
  const ProjectError(this.message);

  @override
  List<Object?> get props => [message];
}