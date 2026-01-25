import 'package:flutter/material.dart';
import 'config/app_environment.dart';
import 'config/app_config.dart';
import 'config/di.dart';
import 'main.dart' as app;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppConfigProvider.init(
    const AppConfig(
      env: AppEnvironment.prod,
      appName: 'YourApp',
      urls: AppUrls(
        auth: 'https://auth.yourdomain.com',
        user: 'https://user.yourdomain.com',
        order: 'https://order.yourdomain.com',
        payment: 'https://pay.yourdomain.com',
        analytics: 'https://analytics.yourdomain.com',
        upload: 'https://upload.yourdomain.com',
      ),
      enableLogging: false,
      showDebugBanner: false,
    ),
  );



  await configureDependencies(AppEnvironment.sit);
  app.main();
}
