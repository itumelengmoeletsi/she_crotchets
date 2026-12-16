import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/projects/domain/repositories/project_repository.dart';
import 'package:frontend/features/projects/data/models/project_model.dart';
import 'project_state.dart';

class ProjectCubit extends Cubit<ProjectState> {
  final ProjectRepository _repository;
  ProjectCubit(this._repository) : super(const ProjectInitial());

  Future<void> submitNewProject(ProjectModel project) async {
    emit(const ProjectSubmitting());
    final result = await _repository.createProject(project);

    if (result.failure != null) {
      (ProjectError(result.failure!.message));
      } else if (result.project != null) {
        emit(ProjectCreated(result.project!));
      }
  }
}