import 'package:frontend/core/network/api_client.dart';
import 'package:frontend/core/constants/api_endpoints.dart';
import 'package:frontend/features/projects/data/models/project_log_model.dart';

class ProjectLogRemoteDatasource {
  final ApiClient apiClient;
  const ProjectLogRemoteDatasource(this.apiClient);

  Future<ProjectLogModel> createProjectLog(Map<String, dynamic> payload) async {
    final response = await apiClient.client.post(ApiEndpoints.projectLogs, data: payload);

    return ProjectLogModel.fromJson(response.data);
  }
}