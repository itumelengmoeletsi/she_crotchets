import 'package:dio/dio.dart';
import 'package:frontend/core/error/failures.dart';
import 'package:frontend/features/projects/domain/entities/project.dart';
import 'package:frontend/features/projects/data/datasources/project_remote_datasource.dart';
import 'package:frontend/features/projects/data/models/project_model.dart';
import 'package:frontend/features/projects/domain/repositories/project_repository.dart';

class ProjectRepositoryImpl implements ProjectRepository{
  final ProjectRemoteDatasource remoteDatasource;

  const ProjectRepositoryImpl(this.remoteDatasource);

  @override
  Future<({Project? project, Failure? failure})> createProject(ProjectModel project) async {
    try {
      final createdProject = await remoteDatasource.createProject(project.toCreateJson());
      return (project: createdProject, failure: null);
    }

    on DioException catch (e) {
      if (e.response != null) {
        final detail = e.response?.data?['detail']?.toString() ?? 'Server error occured';
        return (project: null, failure: ServerFailure(detail));
      }
      return (project: null, failure: const NetworkFailure());
    }

    catch (e) {
      return (
        project: null,
        failure: ServerFailure(e.toString())
      );
    }
  }
}