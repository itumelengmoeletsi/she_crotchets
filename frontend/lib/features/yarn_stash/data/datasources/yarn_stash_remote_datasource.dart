import 'package:frontend/core/network/api_client.dart';
import 'package:frontend/core/constants/api_endpoints.dart';
import 'package:frontend/features/yarn_stash/data/models/yarn_stash_model.dart';

class YarnStashRemoteDatasource {
  final ApiClient apiClient;
  const YarnStashRemoteDatasource(this.apiClient);

  Future<YarnStashModel> createStash(Map<String, dynamic> payload) async {
    final response = await apiClient.client.post(ApiEndpoints.yarnStash, data: payload);

    return YarnStashModel.fromJson(response.data);
  }
}