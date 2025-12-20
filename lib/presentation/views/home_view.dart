import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hkbust/presentation/views/detail_view.dart';
import '../../routes/app_routes.dart';
import '../controllers/home_controller.dart';
import '../widgets/user_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child:  Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.users.length,
        itemBuilder: (context, index) {
          final user = controller.users[index];
          return UserCard(
            user: user,
            onTap:
                () => {
              Get.toNamed(
                AppRoutes.profile.replaceFirst(':id', '${user.id}'),
              ),
            },
          );
        },
      );
    }));
  }
}
