import 'app_environment.dart';

class AppUrls {
  final String auth;
  final String user;
  final String order;
  final String payment;
  final String analytics;
  final String upload;

  const AppUrls({
    required this.auth,
    required this.user,
    required this.order,
    required this.payment,
    required this.analytics,
    required this.upload,
  });
}

class AppConfig {
  final AppEnvironment env;
  final String appName;
  final AppUrls urls;
  final bool enableLogging;
  final bool showDebugBanner;

  const AppConfig({
    required this.env,
    required this.appName,
    required this.urls,
    required this.enableLogging,
    required this.showDebugBanner,
  });
}

abstract class AppConfigProvider {
  static late final AppConfig instance;
  static void init(AppConfig config) => instance = config;
  static AppUrls get urls => instance.urls;
}
