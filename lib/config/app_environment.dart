
enum AppEnvironment { sit, uat, prod }

extension AppEnvironmentX on AppEnvironment {
  String get name => switch (this) {
    AppEnvironment.sit => 'sit',
    AppEnvironment.uat => 'uat',
    AppEnvironment.prod => 'prod',
  };
}