import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:metro_med_grp/presentation/drawer_screen/controller/drawer_controller.dart';
import 'package:metro_med_grp/presentation/rejected_appointment_screen/widgets/rejected_appointment_widgets.dart';

import 'controller/rejected_appointment_controller.dart';

class RejectedAppointmentsPage extends StatelessWidget {
  RejectedAppointmentsPage({super.key});

  final RejectedAppointmentController controller = Get.put(
    RejectedAppointmentController(),
  );
  final drawerController = Get.find<DrawerControllers>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Rejected Appointments',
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
        if (controller.rejectedAppointments.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.block_outlined,
                  size: 80.w,
                  color: const Color(0xFF0b2240).withOpacity(0.3),
                ),
                SizedBox(height: 16.h),
                Text(
                  'No Rejected Appointments',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xFF0b2240).withOpacity(0.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'All appointments are approved or pending',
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
                  RejectedAppointmentWidgets.buildStatItem(
                    '${controller.rejectedAppointments.length}',
                    'Total Rejected',
                    Colors.white,
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: controller.rejectedAppointments.length,
                itemBuilder: (context, index) {
                  final appointment = controller.rejectedAppointments[index];
                  return RejectedAppointmentWidgets.buildAppointmentCard(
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
