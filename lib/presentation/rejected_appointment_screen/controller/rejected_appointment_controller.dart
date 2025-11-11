import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../pending_appointment_screen/model/pending_appointment_model.dart';

class RejectedAppointmentController extends GetxController {
  final rejectedAppointments = <Appointment>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with rejected appointments data
    rejectedAppointments.assignAll([
      Appointment(
        time: "9:00 AM",
        title: "John Peterson",
        category: "General Checkup",
        description: "Routine health checkup and consultation.",
        status: "Rejected",
      ),
      Appointment(
        time: "11:30 AM",
        title: "Diabetes Follow-up",
        category: "Endocrinology",
        description: "Follow-up appointment for diabetes management and medication review.",
        status: "Rejected",
      ),
      Appointment(
        time: "1:45 PM",
        title: "Physical Therapy Session",
        category: "Rehabilitation",
        description: "Therapy session for post-surgery recovery and mobility improvement.",
        status: "Rejected",
      ),
    ]);
  }

  void restoreAppointment(int index) {
    // In real app, you'd update the status in your backend
    final appointment = rejectedAppointments[index];
    rejectedAppointments[index] = Appointment(
      time: appointment.time,
      title: appointment.title,
      category: appointment.category,
      description: appointment.description,
      status: "Restored",
    );
  }

  void deleteAppointment(int index) {
    rejectedAppointments.removeAt(index);
  }
}