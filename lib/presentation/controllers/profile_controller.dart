import 'package:get/get.dart';
import '../../data/models/user_model.dart';

class ProfileController extends GetxController {
  late UserModel user;

  // Mock extra profile data
  final String bio = "Flutter enthusiast | Mobile Developer | Love clean architecture & GetX";
  final int posts = 142;
  final int followers = 2847;
  final int following = 312;

  @override
  void onInit() {
    super.onInit();
    final id = int.tryParse(Get.parameters['id'] ?? '1') ?? 1;
    user = UserModel.fake(id);
  }
}