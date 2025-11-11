import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../model/pending_appointment_model.dart';
class PendingAppointmentController extends GetxController {
  final pendingAppointments = <Appointment>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with your appointments data, marking them as pending
    pendingAppointments.assignAll([
      Appointment(
        time: "2:00 PM",
        title: "Tylis Manalo",
        category: "Supplier",
        description: "Discussion on latest supplier updates, delivery timelines, and next order planning.",
        status: "Pending",
      ),
      Appointment(
        time: "3:30 PM",
        title: "Wing Up Session",
        category: "Physical Therapy",
        description: "Weekly physical therapy session focusing on movement and stretching.",
        status: "Pending",
      ),
      Appointment(
        time: "4:15 PM",
        title: "Nutrition Consult",
        category: "Diet Planning",
        description: "Diet plan discussion and nutritional guidance session.",
        status: "Pending",
      ),
      Appointment(
        time: "5:00 PM",
        title: "Follow-up Check",
        category: "General",
        description: "Regular follow-up appointment for progress monitoring.",
        status: "Pending",
      ),
    ]);
  }

  void approveAppointment(int index) {
    // In real app, you'd update the status in your backend
    final appointment = pendingAppointments[index];
    pendingAppointments[index] = Appointment(
      time: appointment.time,
      title: appointment.title,
      category: appointment.category,
      description: appointment.description,
      status: "Approved",
    );
  }

  void cancelAppointment(int index) {
    pendingAppointments.removeAt(index);
  }
}