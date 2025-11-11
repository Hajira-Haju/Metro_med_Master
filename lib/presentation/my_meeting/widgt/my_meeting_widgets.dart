import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../animated_meeting_dialog/animated_meeting_dialog.dart';
import '../controller/my_meeting_controller.dart';

class MeetingWidget {
  Widget todayMeetings() {
    final controller = Get.find<MyMeetingController>();
    return buildMeetingList(controller.todayMeetings);
  }

  Widget tomorrowMeetings() {
    final controller = Get.find<MyMeetingController>();
    return buildMeetingList(controller.tomorrowMeetings);
  }

  Widget upcomingMeetings() {
    final controller = Get.find<MyMeetingController>();
    return buildMeetingList(controller.upcomingMeetings);
  }

  Widget buildMeetingList(List<dynamic> meetings) {
    if (meetings.isEmpty) {
      return Center(
        child: Text(
          "No meetings scheduled",
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: meetings.length,
      itemBuilder: (context, index) {
        final item = meetings[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => _showAnimatedDialog(context, item),
            child: Container(
              decoration: _boxDecoration(),
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 80,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0b2240).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.groups, color: Color(0xFF0b2240), size: 16),
                          const SizedBox(height: 6),
                          Text(
                            item['timeFrom'] ?? '',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF0b2240),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "to",
                            style: TextStyle(
                              color: const Color(0xFF0b2240).withOpacity(0.7),
                              fontSize: 10,
                            ),
                          ),
                          Text(
                            item['timeTo'] ?? '',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF0b2240),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green[50],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                "Meeting",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF0b2240),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.arrow_forward_ios,
                                color: Color(0xFF0b2240), size: 14),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['title'] ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF0b2240),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Host: ${item['host'] ?? '-'}",
                          style: TextStyle(fontSize: 12, color: Colors.grey[700], height: 1.4),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Attendees: ${item['attendees'] ?? '-'}",
                          style: TextStyle(fontSize: 12, color: Colors.grey[700], height: 1.4),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showAnimatedDialog(BuildContext context, Map<String, dynamic> item) {
    Get.dialog(AnimatedMeetingDialog(item: item));
  }

  static BoxDecoration _boxDecoration() => BoxDecoration(
    gradient: const LinearGradient(
      colors: [Colors.white, Color(0xFFf8f9fa)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
