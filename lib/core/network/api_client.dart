import 'package:dio/dio.dart';
import '../logging/logger.dart';

class ApiClient {
  final Dio _dio;
  final String name;

  ApiClient(String baseUrl, Logger logger)
      : name = baseUrl.split('/').last.split('.').first,
        _dio = Dio(BaseOptions(baseUrl: baseUrl)) {
    logger.addDioInterceptor(_dio);
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
  }

  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? query}) =>
      _dio.get<T>(path, queryParameters: query);

  Future<Response<T>> post<T>(String path, {dynamic data}) =>
      _dio.post<T>(path, data: data);
}
