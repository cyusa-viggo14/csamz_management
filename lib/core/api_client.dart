import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'api_exception.dart';

class ApiClient {
  final Dio _dio;
  final _logger = Logger();

  ApiClient()
      : _dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {'Content-Type': 'application/json'},
          ),
        ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          _logger.i('➡️ ${options.method} ${options.uri}');
          if (options.data != null) _logger.d('Body: ${options.data}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          _logger.i('✅ ${response.statusCode} ${response.requestOptions.uri}');
          handler.next(response);
        },
        onError: (e, handler) {
          _logger.e('❌ ${e.response?.statusCode} ${e.message}');
          handler.next(e);
        },
      ),
    );
  }

  /// GET
  Future<dynamic> get(String url, {Map<String, dynamic>? query}) async {
    try {
      final r = await _dio.get(url, queryParameters: query);
      return r.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// POST
  Future<dynamic> post(String url, {dynamic data}) async {
    try {
      final r = await _dio.post(url, data: data);
      return r.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// PUT
  Future<dynamic> put(String url, {dynamic data}) async {
    try {
      final r = await _dio.put(url, data: data);
      return r.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// PATCH
  Future<dynamic> patch(String url, {dynamic data}) async {
    try {
      final r = await _dio.patch(url, data: data);
      return r.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// DELETE
  Future<dynamic> delete(String url, {dynamic data}) async {
    try {
      final r = await _dio.delete(url, data: data);
      return r.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}