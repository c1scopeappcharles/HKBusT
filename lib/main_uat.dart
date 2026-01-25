import 'package:flutter/material.dart';
import 'config/app_environment.dart';
import 'config/app_config.dart';
import 'config/di.dart';
import 'main.dart' as app;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppConfigProvider.init(
    const AppConfig(
      env: AppEnvironment.uat,
      appName: '[UAT] YourApp',
      urls: AppUrls(
        auth: 'https://auth-uat.yourdomain.com',
        user: 'https://user-uat.yourdomain.com',
        order: 'https://order-uat.yourdomain.com',
        payment: 'https://pay-uat.yourdomain.com',
        analytics: 'https://analytics-uat.yourdomain.com',
        upload: 'https://upload-uat.yourdomain.com',
      ),
      enableLogging: true,
      showDebugBanner: true,
    ),
  );


  await configureDependencies(AppEnvironment.sit);
  app.main();
}
