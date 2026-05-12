import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:medipulse_ai/core/constants/api_constants.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/core/network/network_info.dart';

class ApiClient {

  ApiClient({
    required this.networkInfo,
    Dio? dioClient,
  }) : dio = dioClient ?? _createDio();
  final Dio dio;
  final NetworkInfo networkInfo;

  static Dio _createDio() {
    final dio = Dio(BaseOptions(
      baseUrl: ApiConstants.supabaseUrl,
      connectTimeout: const Duration(milliseconds: 30000),
      receiveTimeout: const Duration(milliseconds: 30000),
      sendTimeout: const Duration(milliseconds: 30000),
      headers: {
        'Content-Type': 'application/json',
        'apikey': ApiConstants.supabaseAnonKey,
        'Authorization': 'Bearer ${ApiConstants.supabaseAnonKey}',
      },
    ));

    dio.interceptors.add(LogInterceptor(
      request: true,
      response: true,
      error: true,
      requestBody: true,
      responseBody: true,
    ));

    return dio;
  }

  void updateAuthToken(String? token) {
    if (token != null) {
      dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      dio.options.headers['Authorization'] = 'Bearer ${ApiConstants.supabaseAnonKey}';
    }
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw NetworkException();
      }

      return await dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw NetworkException();
      }

      return await dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw NetworkException();
      }

      return await dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw NetworkException();
      }

      return await dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final isConnected = await networkInfo.isConnected;
      if (!isConnected) {
        throw NetworkException();
      }

      return await dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  ApiException _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;
        return ApiException.fromResponse(statusCode ?? 0, data);

      case DioExceptionType.cancel:
        return ApiException(message: 'Request was cancelled');

      case DioExceptionType.connectionError:
        return NetworkException();

      case DioExceptionType.badCertificate:
        return ApiException(message: 'Bad certificate');

      case DioExceptionType.unknown:
      default:
        if (error.error is NetworkException) {
          return error.error as NetworkException;
        }
        return ApiException(message: 'An unknown error occurred: ${error.message}');
    }
  }
}
