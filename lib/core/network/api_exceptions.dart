import 'package:dio/dio.dart';
import 'package:foody2/core/network/api_error.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(message: 'Connection timeout');

      case DioExceptionType.sendTimeout:
        return ApiError(message: 'Send timeout');

      case DioExceptionType.receiveTimeout:
        return ApiError(message: 'Receive timeout');

      case DioExceptionType.badCertificate:
        return ApiError(message: 'Bad certificate');

      case DioExceptionType.badResponse:
        return ApiError(message: 'Bad response from server');

      case DioExceptionType.cancel:
        return ApiError(message: 'Request cancelled');

      case DioExceptionType.connectionError:
        return ApiError(message: 'No internet connection');

      case DioExceptionType.unknown:
        return ApiError(message: 'Unexpected error');

      case DioExceptionType.transformTimeout:
        return ApiError(message: 'Transform timeout');
    }
  }
}
