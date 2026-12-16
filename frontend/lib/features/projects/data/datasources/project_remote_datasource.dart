import 'package:frontend/core/network/api_client.dart';
import 'package:frontend/core/constants/api_endpoints.dart';
import 'package:frontend/features/projects/data/models/project_model.dart';

class ProjectRemoteDatasource {
  final ApiClient apiClient;
  const ProjectRemoteDatasource(this.apiClient);

  Future<ProjectModel> createProject(Map<String, dynamic> payload) async {
    final response = await apiClient.client.post(ApiEndpoints.projects, data: payload);

    return ProjectModel.fromJson(response.data);
  }
}