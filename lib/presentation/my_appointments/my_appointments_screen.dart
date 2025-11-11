import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:metro_med_grp/presentation/my_appointments/controller/appointment_controller.dart';
import 'package:metro_med_grp/presentation/my_appointments/widget/appointment_widget.dart';

class MyAppointmentsScreen extends StatelessWidget {
  MyAppointmentsScreen({super.key});

  final controller = Get.put(AppointmentController());
  final wi = AppointmentWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: PageView(
        children: [
          _buildAppointmentPage("Today", DateTime.now(), wi.todayAppointments()),
          _buildAppointmentPage(
              "Tomorrow",
              DateTime.now().add(const Duration(days: 1)),
              wi.tomorrowAppointments()),
          _buildUpcomingPage("Upcoming"),
        ],
      ),
    );
  }

  // 🔹 For "Today" and "Tomorrow"
  Widget _buildAppointmentPage(String title, DateTime date, Widget content) {
    String formattedDate = DateFormat('dd MMM yyyy').format(date);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                formattedDate,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
        Expanded(child: content),
      ],
    );
  }

  // 🔹 For "Upcoming" (grouped by sample dates)
  Widget _buildUpcomingPage(String title) {
    final controller = Get.find<AppointmentController>();

    // Fake grouping dates for now
    final groupedDates = [
      DateTime.now().add(const Duration(days: 2)),
      DateTime.now().add(const Duration(days: 3)),
    ];

    // Split appointments into groups based on index
    final allUpcoming = controller.upcomingAppointments;
    final group1 = allUpcoming.take(2).toList();
    final group2 = allUpcoming.skip(2).toList();

    final grouped = {
      DateFormat('dd MMM yyyy').format(groupedDates[0]): group1,
      DateFormat('dd MMM yyyy').format(groupedDates[1]): group2,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Expanded(
          child: ListView(
            children: grouped.entries.map((entry) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Date Header
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  // 🔹 Appointments for that date
                  AppointmentWidget().buildAppointmentList(entry.value),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
