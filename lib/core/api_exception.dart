import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  factory ApiException.fromDio(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return ApiException(
        data['message'].toString(),
        statusCode: e.response?.statusCode,
      );
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('Request timed out. Check your server connection.');
      case DioExceptionType.connectionError:
        return ApiException(
          'Cannot connect to server. Make sure Apache & MySQL are running in XAMPP.',
        );
      case DioExceptionType.badResponse:
        return ApiException(
          'Server error (${e.response?.statusCode ?? 'unknown'})',
          statusCode: e.response?.statusCode,
        );
      default:
        return ApiException('Unexpected error: ${e.message}');
    }
  }

  @override
  String toString() => message;
}