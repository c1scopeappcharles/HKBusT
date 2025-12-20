import 'package:get/get.dart';
import 'package:hkbust/presentation/controllers/main_controller.dart';
import '../../presentation/controllers/home_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
  }
}