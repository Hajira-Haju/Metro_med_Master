import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:metro_med_grp/presentation/my_meeting/controller/my_meeting_controller.dart';
import 'package:metro_med_grp/presentation/my_meeting/widgt/my_meeting_widgets.dart';

class MyMeetingsScreen extends StatelessWidget {
  MyMeetingsScreen({super.key});
  final controller = Get.put(MyMeetingController());

  @override
  Widget build(BuildContext context) {
    final meetingWidget = MeetingWidget();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: PageView(
        children: [
          _buildMeetingPage(
            "Today",
            DateTime.now(),
            meetingWidget.todayMeetings(),
          ),
          _buildMeetingPage(
            "Tomorrow",
            DateTime.now().add(const Duration(days: 1)),
            meetingWidget.tomorrowMeetings(),
          ),
          _buildUpcomingPage("Upcoming"),
        ],
      ),
    );
  }

  // 🔹 For "Today" and "Tomorrow"
  Widget _buildMeetingPage(String title, DateTime date, Widget content) {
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

  // 🔹 For "Upcoming"
  Widget _buildUpcomingPage(String title) {
    final controller = Get.find<MyMeetingController>();

    // Fake grouping dates for now (like in appointments)
    final groupedDates = [
      DateTime.now().add(const Duration(days: 2)),
      DateTime.now().add(const Duration(days: 3)),
    ];

    final allUpcoming = controller.upcomingMeetings;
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    child: Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  // 🔹 Meetings for that date
                  MeetingWidget().buildMeetingList(entry.value),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
