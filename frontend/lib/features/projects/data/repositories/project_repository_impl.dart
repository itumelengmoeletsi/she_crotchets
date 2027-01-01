import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:frontend/core/error/failures.dart';
import 'package:frontend/features/projects/domain/entities/project.dart';
import 'package:frontend/features/projects/data/datasources/project_remote_datasource.dart';
import 'package:frontend/features/projects/data/models/project_model.dart';
import 'package:frontend/features/projects/domain/repositories/project_repository.dart';
import 'package:frontend/core/network/dio_error_handler.dart';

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
      return (project: null, failure: mapDioExceptionToFailure(e));
    }

    catch (e, stackTrace) {
      debugPrint('Unexpected error: $e\n$stackTrace'); // temporary safety net so nothing fails silently. remove when errors are caught and issues resolved
      return (
        project: null,
        failure: ServerFailure(e.toString())
      );
    }
  }
}