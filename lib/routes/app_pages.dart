import 'package:get/get.dart';
import 'package:hkbust/bindings/main_binding.dart';

import '../bindings/home_binding.dart';
import '../bindings/detail_binding.dart';
import '../bindings/profile_binding.dart';
import '../presentation/views/detail_view.dart';
import '../presentation/views/home_view.dart';
import '../presentation/views/main_view.dart';
import '../presentation/views/profile_view.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.main,
      page: () => const MainView(),
      binding: MainBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailView(),
      binding: DetailBinding(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),  // ← 新增
      transition: Transition.rightToLeft,
    ),
  ];
}