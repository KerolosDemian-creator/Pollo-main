import 'package:dio/dio.dart';

class ApiService {
  final Dio dio;
  ApiService(this.dio);

  Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio.get(endpoint, queryParameters: queryParameters);
    } on DioException {
      rethrow; // ✅
    }
  }

  Future<Response> post({
    required String endpoint,
    required dynamic data,
  }) async {
    try {
      return await dio.post(endpoint, data: data);
    } on DioException {
      rethrow; // ✅
    }
  }

  Future<Response> put({
    required String endpoint,
    dynamic queryParameters,
    dynamic data,
  }) async {
    try {
      return await dio.put(endpoint,
          queryParameters: queryParameters, data: data);
    } on DioException {
      rethrow; // ✅
    }
  }

  Future<Response> delete({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio.delete(endpoint, queryParameters: queryParameters);
    } on DioException {
      rethrow; // ✅
    }
  }
}
