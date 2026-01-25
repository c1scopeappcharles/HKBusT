import 'package:get_it/get_it.dart';
import 'app_environment.dart';
import 'app_config.dart';
import '../core/network/api_client.dart';
import '../core/logging/logger.dart';
import '../features/auth/domain/auth_repository.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies(AppEnvironment env) async {
  final config = AppConfigProvider.instance;

  // Core
  getIt.registerSingleton<AppConfig>(config);
  getIt.registerLazySingleton<Logger>(() => Logger(config.enableLogging));

  // 6 個 domain 的獨立 client
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(config.urls.auth, getIt<Logger>()),
    instanceName: 'auth',
  );
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(config.urls.user, getIt<Logger>()),
    instanceName: 'user',
  );
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(config.urls.order, getIt<Logger>()),
    instanceName: 'order',
  );
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(config.urls.payment, getIt<Logger>()),
    instanceName: 'payment',
  );
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(config.urls.analytics, getIt<Logger>()),
    instanceName: 'analytics',
  );
  getIt.registerLazySingleton<ApiClient>(
        () => ApiClient(config.urls.upload, getIt<Logger>()),
    instanceName: 'upload',
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(getIt<ApiClient>(instanceName: 'auth')),
  );
}
