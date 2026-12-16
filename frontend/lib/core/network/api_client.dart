import 'package:dio/dio.dart';
import 'package:frontend/core/config/app_config.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: { // telling fastapi that things are formatted in json
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      }
    ));
    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody:true)); //TODO: later add Authourization: Bearer <token>
  }

  Dio get client => _dio; 
}
