import 'package:get/get.dart';
import '../../data/models/user_model.dart';

class MainController extends GetxController {
  var users = <UserModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
   // loadUsers();
  }

  void loadUsers() {
    isLoading(true);
    // Simulate API delay
    Future.delayed(const Duration(milliseconds: 800), () {
      users.assignAll(List.generate(10, (i) => UserModel.fake(i + 1)));
      isLoading(false);
    });
  }
}