import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.user.name),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: NetworkImage(controller.user.avatar),
            ),
            const SizedBox(height: 24),
            Text('ID: ${controller.user.id}', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 12),
            Text(controller.user.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(controller.user.email, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}