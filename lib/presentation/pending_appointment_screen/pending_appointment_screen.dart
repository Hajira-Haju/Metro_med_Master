import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:metro_med_grp/presentation/drawer_screen/controller/drawer_controller.dart';
import 'package:metro_med_grp/presentation/pending_appointment_screen/widgets/pending_appointment_widgets.dart';

import 'controller/pending_appointment_controller.dart';
import 'model/pending_appointment_model.dart';

class PendingAppointmentsPage extends StatelessWidget {
  PendingAppointmentsPage({super.key});

  final PendingAppointmentController controller = Get.put(
    PendingAppointmentController(),
  );
  final drawerController = Get.find<DrawerControllers>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Pending Appointments',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF0b2240),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            drawerController.scaffoldKey.currentState!
                .openDrawer(); // Navigate back
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Add filter functionality
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.pendingAppointments.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 80.w,
                  color: const Color(0xFF0b2240).withOpacity(0.3),
                ),
                SizedBox(height: 16.h),
                Text(
                  'No Pending Appointments',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xFF0b2240).withOpacity(0.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'All appointments have been processed',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF0b2240).withOpacity(0.4),
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // Header stats
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: const Color(0xFF0b2240),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20.r),
                  bottomRight: Radius.circular(20.r),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PendingAppointmentWidgets.buildStatItem(
                    '${controller.pendingAppointments.length}',
                    'Total Pending',
                    Colors.white,
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: controller.pendingAppointments.length,
                itemBuilder: (context, index) {
                  final appointment = controller.pendingAppointments[index];
                  return PendingAppointmentWidgets.buildAppointmentCard(
                    appointment,
                    index,
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
