import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hkbust/presentation/controllers/main_controller.dart';
import 'package:hkbust/presentation/views/detail_view.dart';
import '../../routes/app_routes.dart';
import '../controllers/home_controller.dart';
import '../widgets/top_bar.dart';
import '../widgets/user_card.dart';
import 'home_view.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: TopBar(leftIcon: Icons.arrow_back,
          rightIcon: Icons.settings,
          title: 'Custom Top Bar',),
        body:ModernNavBar3()
      /*     Obx(() {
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
              onTap: () => {
              Get.toNamed(AppRoutes.profile.replaceFirst(':id', '${user.id}'))
              },
            );
          },
        );
      }),*/
    );
  }
}

class ModernNavBar3 extends StatefulWidget {
  const ModernNavBar3({super.key});

  @override
  _ModernNavBar3State createState() => _ModernNavBar3State();
}

class _ModernNavBar3State extends State<ModernNavBar3> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeView(),
    Center(child: Text('Bookmark', style: TextStyle(fontSize: 32, color: Colors.white))),
    Center(child: Text('Search', style: TextStyle(fontSize: 32, color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Color(0xFF1a1a2e),
      body:
        _pages[_selectedIndex]
      ,
      bottomNavigationBar: Container(
        margin: EdgeInsets.all(20),
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(35),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(0, 242, 159, 58).withOpacity(0.8),
                    Color.fromARGB(0, 242, 182, 61).withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(35),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildGlassNavItem(Icons.home_rounded, 0),
                  _buildGlassNavItem(Icons.bookmark_rounded, 1),
                  _buildGlassNavItem(Icons.search_rounded, 2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassNavItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFe94560).withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          color: isSelected ? Color(0xFFe94560) : Colors.white70,
          size: 28,
        ),
      ),
    );
  }
}