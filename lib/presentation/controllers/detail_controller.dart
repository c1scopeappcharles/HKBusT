import 'package:get/get.dart';
import '../../data/models/user_model.dart';

class DetailController extends GetxController {
  late UserModel user;

  @override
  void onInit() {
    super.onInit();
    final id = int.tryParse(Get.parameters['id'] ?? '1') ?? 1;
    user = UserModel.fake(id);
  }
}