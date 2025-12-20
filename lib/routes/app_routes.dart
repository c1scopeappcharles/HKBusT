class AppRoutes {
  AppRoutes._();  // 防止實例化

  static const String main = '/';
  static const String home = '/home';
  static const String detail = '/detail';
  static const String profile = '/profile/:id';  // 動態參數
}