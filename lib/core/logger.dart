import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class Logger {
  final bool enabled;
  final PrettyDioLogger _prettyLogger;

  Logger(this.enabled) : _prettyLogger = PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    responseHeader: false,
    error: true,
    maxWidth: 90,
  );

  void addDioInterceptor(dynamic dio) {
    if (enabled) dio.interceptors.add(_prettyLogger);
  }
}
