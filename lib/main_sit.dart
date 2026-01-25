import 'package:flutter/material.dart';
import 'config/app_config.dart';
import 'config/app_environment.dart';
import 'config/di.dart';
import 'main.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppConfigProvider.init(const AppConfig(
    env: AppEnvironment.sit,
    appName: '[SIT] YourApp',
    urls: AppUrls(
      auth: 'https://auth-sit.api.com',
      user: 'https://user-sit.api.com',
      order: 'https://order-sit.api.com',
      payment: 'https://pay-sit.api.com',
      analytics: 'https://analytics-sit.api.com',
      upload: 'https://upload-sit.api.com',
    ),
    enableLogging: true,
    showDebugBanner: true,
  ));

  await configureDependencies(AppEnvironment.sit);
  runApp(const App());
}
