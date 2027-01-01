import 'package:dio/dio.dart';
import 'package:frontend/core/error/failures.dart';

Failure mapDioExceptionToFailure(DioException e) {
  if (e.type == DioExceptionType.badResponse) {
    final data = e.response?.data;
    String message = 'Server error (${e.response?.statusCode})';

    if (data is Map && data['detail'] != null) {
      final detail = data['detail'];

      if (detail is String) {
        // FastAPI HTTPException, e.g. {"detail": "Not authenticated"}
        message = detail;
      } else if (detail is List && detail.isNotEmpty) {
        // FastAPI 422 pydantic error e.g. {"detail": [{"msg": "..."}]}
        final firstError = detail.first;
        if (firstError is Map && firstError['msg'] != null) {
          message = firstError['msg'].toString();
        }
      }
    }

    return ServerFailure(message);
  }

  return const NetworkFailure(
    'Cannot connect to the server. Please check your connection.',
  );
}