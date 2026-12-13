import 'package:dio/dio.dart';
import 'package:foody2/core/network/dio_client.dart';
import 'package:foody2/core/network/api_exceptions.dart';

class ApiService {
  final Dio _dio = DioClient().dio;

  ///CRUD METHODS

  /// GET
  Future<dynamic> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      return response.data;
    } on DioException catch (error) {
      throw ApiExceptions.handleError(error);
    }
  }

  /// POST
  Future<dynamic> post({required String endpoint, dynamic data}) async {
    try {
      final response = await _dio.post(endpoint, data: data);

      return response.data;
    } on DioException catch (error) {
      throw ApiExceptions.handleError(error);
    }
  }

  /// PUT || UPDATE
  Future<dynamic> put({required String endpoint, dynamic data}) async {
    try {
      final response = await _dio.put(endpoint, data: data);

      return response.data;
    } on DioException catch (error) {
      throw ApiExceptions.handleError(error);
    }
  }

  /// DELETE
  Future<dynamic> delete({required String endpoint}) async {
    try {
      final response = await _dio.delete(endpoint);

      return response.data;
    } on DioException catch (error) {
      throw ApiExceptions.handleError(error);
    }
  }
}
