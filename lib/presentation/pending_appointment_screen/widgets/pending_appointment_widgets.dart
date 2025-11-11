import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../model/pending_appointment_model.dart';
class PendingAppointmentWidgets{
  static Widget buildStatItem(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: color.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  static Widget buildAppointmentCard(Appointment appointment, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0b2240).withOpacity(0.08),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: const Color(0xFF0b2240).withOpacity(0.08),
          width: 0.5.w,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row with time and status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0b2240),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    appointment.time,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0b2240).withOpacity(0.05),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(color: const Color(0xFF0b2240).withOpacity(0.2)),
                  ),
                  child: Text(
                    appointment.status,
                    style: TextStyle(
                      color: const Color(0xFF0b2240),
                      fontWeight: FontWeight.w500,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Title and category row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon placeholder
                Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0b2240).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.calendar_today,
                    size: 16.w,
                    color: const Color(0xFF0b2240),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appointment.title,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF0b2240),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        appointment.category,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF0b2240).withOpacity(0.6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            // Description
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: const Color(0xFF0b2240).withOpacity(0.03),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                appointment.description,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF0b2240).withOpacity(0.7),
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
