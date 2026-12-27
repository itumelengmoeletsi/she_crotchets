import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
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
      if (e.type == DioExceptionType.badResponse) {
        final data = e.response?.data;
        String message = 'Server error (${e.response?.statusCode})';

        if (data is Map && data['detail'] != null) {
          final detail = data['detail'];

          if (detail is String) {
            // FastAPI HTTPException, e.g. {"detail"; "Not authenticated"}
            message = detail;
          } else if (detail is List && detail.isNotEmpty) {
            // FastAPI 422 pydantic error, e.g {"detail": [{"msg": "..."}]}
            final firstError = detail.first;
            if (firstError is Map && firstError['msg'] != null) {
              message = firstError['msg'].toString();
            }
          }
        }

        return (project: null, failure: ServerFailure(message));
      }
      return (
        project: null,
        failure: const NetworkFailure(
          'Cannot connect to the server. Please check your connection.'
        )
      );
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