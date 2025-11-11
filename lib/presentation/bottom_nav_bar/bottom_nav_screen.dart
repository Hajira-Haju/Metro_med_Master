import 'package:flutter/material.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
import 'package:get/get.dart';
import 'package:metro_med_grp/presentation/drawer_screen/controller/drawer_controller.dart';
import '../notification_screen/notification_screen.dart';
import 'controller/bottom_nav_controller.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final controller = Get.put(BottomNavController());
  final drawerController = Get.find<DrawerControllers>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      backgroundColor: const Color(0xFF0b2240),
      body: Obx(
            () => IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.pages,
        ),
      ),
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 120),
        child: SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF0b2240),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Drawer button
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: () => drawerController.scaffoldKey.currentState?.openDrawer(),
                    icon: const Icon(Icons.menu, color: Colors.white, size: 22),
                  ),
                ),

                // Logo
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Image.asset(
                    'assets/mlogo.png',
                    height: 80,
                    width: 130,
                    fit: BoxFit.contain,
                  ),
                ),

                // Notifications
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: () => Get.to(NotificationScreen()),
                    icon: const Icon(Icons.notifications_none, color: Colors.white, size: 22),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // 🔹 Bottom Navigation Bar
      bottomNavigationBar: Obx(
            () => Container(
          margin: const EdgeInsets.only(bottom: 8),
          child: SnakeNavigationBar.gradient(
            behaviour: SnakeBarBehaviour.floating,
            snakeShape: SnakeShape.rectangle,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(25)),
            ),
            padding: const EdgeInsets.all(12),
            snakeViewGradient: const LinearGradient(
              colors: [Colors.white, Colors.white],
            ),
            selectedItemGradient: const LinearGradient(
              colors: [Color(0xFF0b2240), Color(0xFF0b2240)],
            ),
            unselectedItemGradient: const LinearGradient(
              colors: [Colors.white, Colors.white],
            ),
            backgroundGradient: const LinearGradient(
              colors: [Color(0xFF1a3a5f), Color(0xFF1a3a5f)],
            ),
            // Always show both icons and labels
            showUnselectedLabels: true,
            showSelectedLabels: true,
            selectedLabelStyle: const TextStyle(color: Colors.white, fontSize: 12),
            unselectedLabelStyle: const TextStyle(color: Colors.white70, fontSize: 12),
            currentIndex: controller.selectedIndex.value,
            onTap: (index) => controller.changeTab(index),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today, size: 30),
                label: 'Appointments',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.people, size: 30),
                label: 'Meetings',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
