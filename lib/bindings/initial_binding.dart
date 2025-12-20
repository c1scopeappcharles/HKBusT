import 'package:get/get.dart';

import '../presentation/controllers/detail_controller.dart';
import '../presentation/controllers/home_controller.dart';
import '../presentation/controllers/profile_controller.dart';

// Place for global services (Dio, Hive, SharedPreferences, etc.)
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Example: Get.put(DioClient());
    // Get.put(AuthService(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(DetailController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
  }
}