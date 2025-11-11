import 'package:get/get.dart';

class MyMeetingController extends GetxController {
  final meetings = [
    {
      "title": "Team Strategy Meeting",
      "host": "Dr. Williams",
      "timeFrom": "10:00 AM",
      "timeTo": "11:30 AM",
      "attendees": "Dr. Smith, Dr. Adams, Nurse Amy, Technician John",
      "dateType": "today",
    },
    {
      "title": "Inter-Department Sync",
      "host": "Dr. Johnson",
      "timeFrom": "2:00 PM",
      "timeTo": "3:00 PM",
      "attendees": "Admin Staff, IT Team, HR Representatives",
      "dateType": "today",
    },
    {
      "title": "Project Planning Session",
      "host": "Dr. Anderson",
      "timeFrom": "9:00 AM",
      "timeTo": "10:30 AM",
      "attendees": "Project Managers, Team Leads",
      "dateType": "tomorrow",
    },
    {
      "title": "Budget Review",
      "host": "Dr. Martinez",
      "timeFrom": "1:00 PM",
      "timeTo": "2:30 PM",
      "attendees": "Finance Team, Department Heads",
      "dateType": "tomorrow",
    },
    {
      "title": "Training Session",
      "host": "Dr. Anderson",
      "timeFrom": "4:00 PM",
      "timeTo": "5:30 PM",
      "attendees": "Medical Staff, Technicians",
      "dateType": "upcoming",
    },
    {
      "title": "Case Review",
      "host": "Dr. Martinez",
      "timeFrom": "6:00 PM",
      "timeTo": "7:00 PM",
      "attendees": "Senior Doctors, Specialists",
      "dateType": "upcoming",
    },
    {
      "title": "Quarterly Review",
      "host": "Dr. Wilson",
      "timeFrom": "11:00 AM",
      "timeTo": "12:30 PM",
      "attendees": "Board Members, Executives",
      "dateType": "upcoming",
    },
    {
      "title": "Technology Upgrade Meeting",
      "host": "IT Director",
      "timeFrom": "3:00 PM",
      "timeTo": "4:30 PM",
      "attendees": "IT Department, Medical Equipment Team",
      "dateType": "upcoming",
    },
  ].obs;

  // Helper methods to get filtered meetings
  List<dynamic> get todayMeetings {
    return meetings.where((item) => item['dateType'] == 'today').toList();
  }

  List<dynamic> get tomorrowMeetings {
    return meetings.where((item) => item['dateType'] == 'tomorrow').toList();
  }

  List<dynamic> get upcomingMeetings {
    return meetings.where((item) => item['dateType'] == 'upcoming').toList();
  }
}
