import 'package:get/get.dart';

// Place for global services (Dio, Hive, SharedPreferences, etc.)
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Example: Get.put(DioClient());
    // Get.put(AuthService(), permanent: true);
  }
}