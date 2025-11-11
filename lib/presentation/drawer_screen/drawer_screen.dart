import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:metro_med_grp/presentation/bottom_nav_bar/bottom_nav_screen.dart';
import 'package:metro_med_grp/presentation/drawer_screen/controller/drawer_controller.dart';
import 'package:metro_med_grp/presentation/drawer_screen/widget/drawer_widget.dart';

import '../pending_appointment_screen/pending_appointment_screen.dart';
import '../rejected_appointment_screen/rejected_appointment_screen.dart';
import '../support_screen/support_screen.dart';

class DrawerScreen extends StatelessWidget {
  DrawerScreen({super.key});
  final controller = Get.put(DrawerControllers());
  @override
  Widget build(BuildContext context) {
    final wi = DrawerWidget();
    return Scaffold(
      key: controller.scaffoldKey,
      body: Obx(
        () => IndexedStack(
          index: controller.selectedDrawerIndex.value,
          children: [
            BottomNavScreen(),
            PendingAppointmentsPage(),
            RejectedAppointmentsPage(),
            AppInfoScreen(),
          ],
        ),
      ),
      // 🔹 Drawer
      drawer: Drawer(
        backgroundColor: const Color(0xFF0b2240),
        child: Obx(
          () => ListView(
            padding: EdgeInsets.zero,
            children: [
              SizedBox(
                height: 210,
                child: DrawerHeader(
                  margin: EdgeInsets.zero,
                  padding: EdgeInsets.zero,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1a3a5f),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // 🔹 Background Image (fills perfectly)
                        Image.asset(
                          'assets/person.jpg',
                          fit: BoxFit.cover, // ensures full coverage without distortion
                          alignment: Alignment.center, // keeps face centered
                        ),

                        // 🔹 Semi-transparent overlay
                        Container(
                          color: Colors.black.withOpacity(0.4),
                        ),

                        // 🔹 Text content
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Dr. Smith",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Chief Secretary",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),


              wi.drawerItem(
                icon: Icons.home,
                title: "Home",
                index: 0,
                controller: controller,
                onTap: () {
                  controller.selectedDrawerIndex.value = 0;
                  // controller.changeTab(0);
                  Get.back();
                },
              ),
              wi.drawerItem(
                icon: Icons.pending_actions,
                title: "Pending Requests",
                index: 1,
                controller: controller,
                onTap: () {
                  controller.selectedDrawerIndex.value = 1;
                  Get.back();
                },
              ),
              wi.drawerItem(
                icon: Icons.block,
                title: "Rejected Requests",
                index: 2,
                controller: controller,
                onTap: () {
                  controller.selectedDrawerIndex.value = 2;
                  Get.back();
                },
              ),
              wi.drawerItem(
                icon: Icons.support,
                title: "Support",
                index: 3,
                controller: controller,
                onTap: () {
                  controller.selectedDrawerIndex.value = 3;
                  Get.back();
                },
              ),
              wi.drawerItem(
                icon: Icons.logout,
                title: "Logout",
                index: 4,
                controller: controller,
                color: Colors.redAccent,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
