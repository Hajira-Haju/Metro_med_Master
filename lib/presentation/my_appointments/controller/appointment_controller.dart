import 'package:get/get.dart';

class AppointmentController extends GetxController{

  final appointments = [
    {
      "time": "2:00 PM",
      "title": "Tylis Manalo",
      "category": "Supplier",
      "description": "Discussion on latest supplier updates, delivery timelines, and next order planning.",
      "dateType": "today"
    },
    {
      "time": "3:30 PM",
      "title": "Wing Up Session",
      "category": "Physical Therapy",
      "description": "Weekly physical therapy session focusing on movement and stretching.",
      "dateType": "today"
    },
    {
      "time": "11:00 AM",
      "title": "Team Meeting",
      "category": "Business",
      "description": "Weekly team sync meeting to discuss progress and upcoming tasks.",
      "dateType": "tomorrow"
    },
    {
      "time": "2:30 PM",
      "title": "Dental Checkup",
      "category": "Medical",
      "description": "Regular dental checkup and cleaning appointment.",
      "dateType": "tomorrow"
    },
    {
      "time": "10:00 AM",
      "title": "Project Review",
      "category": "Work",
      "description": "Quarterly project review with stakeholders.",
      "dateType": "upcoming"
    },
    {
      "time": "3:00 PM",
      "title": "Specialist Consultation",
      "category": "Medical",
      "description": "Consultation with specialist doctor for detailed analysis.",
      "dateType": "upcoming"
    },
    {
      "time": "4:15 PM",
      "title": "Nutrition Consult",
      "category": "Diet Planning",
      "description": "Diet plan discussion and nutritional guidance session.",
      "dateType": "upcoming"
    },
    {
      "time": "5:00 PM",
      "title": "Follow-up Check",
      "category": "General",
      "description": "Regular follow-up appointment for progress monitoring.",
      "dateType": "upcoming"
    },
  ].obs;

  // Helper methods to get filtered appointments
  List<dynamic> get todayAppointments {
    return appointments.where((item) => item['dateType'] == 'today').toList();
  }

  List<dynamic> get tomorrowAppointments {
    return appointments.where((item) => item['dateType'] == 'tomorrow').toList();
  }

  List<dynamic> get upcomingAppointments {
    return appointments.where((item) => item['dateType'] == 'upcoming').toList();
  }
}