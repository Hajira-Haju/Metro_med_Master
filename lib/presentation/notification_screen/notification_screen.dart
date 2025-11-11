import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      "title": "Appointment Reminder",
      "message": "Your appointment with Dr. Smith is scheduled for tomorrow at 2:00 PM",
      "time": "10 min ago",
      "type": "appointment",
      "isRead": false,
    },
    {
      "title": "New Message",
      "message": "You have a new message from the nursing staff regarding your recent visit",
      "time": "1 hour ago",
      "type": "message",
      "isRead": false,
    },
    {
      "title": "Lab Results Ready",
      "message": "Your recent lab test results are now available for review",
      "time": "3 hours ago",
      "type": "results",
      "isRead": true,
    },
    {
      "title": "Prescription Update",
      "message": "Your prescription has been updated. Please check your medication list",
      "time": "5 hours ago",
      "type": "prescription",
      "isRead": true,
    },
    {
      "title": "Payment Confirmation",
      "message": "Your recent payment has been processed successfully",
      "time": "1 day ago",
      "type": "payment",
      "isRead": true,
    },
    {
      "title": "Health Tip",
      "message": "Remember to stay hydrated and take regular breaks during work",
      "time": "2 days ago",
      "type": "health_tip",
      "isRead": true,
    },
  ];

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification['isRead'] = true;
      }
    });
    Get.snackbar(
      'Success',
      'All notifications marked as read',
      backgroundColor: const Color(0xFF0b2240),
      colorText: Colors.white,
    );
  }

  void _clearAllNotifications() {
    setState(() {
      _notifications.clear();
    });
    Get.snackbar(
      'Cleared',
      'All notifications have been cleared',
      backgroundColor: const Color(0xFF0b2240),
      colorText: Colors.white,
    );
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'appointment':
        return Icons.calendar_today;
      case 'message':
        return Icons.message;
      case 'results':
        return Icons.assignment;
      case 'prescription':
        return Icons.medication;
      case 'payment':
        return Icons.payment;
      case 'health_tip':
        return Icons.favorite;
      default:
        return Icons.notifications;
    }
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'appointment':
        return Colors.blue;
      case 'message':
        return Colors.green;
      case 'results':
        return Colors.orange;
      case 'prescription':
        return Colors.purple;
      case 'payment':
        return Colors.teal;
      case 'health_tip':
        return Colors.red;
      default:
        return const Color(0xFF0b2240);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0b2240),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF0b2240),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Notifications Count
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: const Color(0xFF0b2240),
              child: Row(
                children: [
                  Text(
                    '${_notifications.where((n) => !n['isRead']).length} Unread',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_notifications.length} Total',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Notifications List
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: _notifications.isEmpty
                    ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.notifications_off,
                        size: 80,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No Notifications',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'You\'re all caught up!',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _notifications.length,
                  itemBuilder: (context, index) {
                    final notification = _notifications[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                          border: !notification['isRead']
                              ? Border.all(
                            color: const Color(0xFF0b2240),
                            width: 1,
                          )
                              : null,
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () {
                              setState(() {
                                notification['isRead'] = true;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Notification Icon
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: _getNotificationColor(
                                          notification['type'])
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      _getNotificationIcon(
                                          notification['type']),
                                      color: _getNotificationColor(
                                          notification['type']),
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  // Notification Content
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                notification['title'],
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: const Color(0xFF0b2240),
                                                ),
                                              ),
                                            ),
                                            if (!notification['isRead'])
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: const BoxDecoration(
                                                  color: Color(0xFF0b2240),
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          notification['message'],
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey[700],
                                            height: 1.4,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          notification['time'],
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey[500],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      // Clear All Button
      floatingActionButton: _notifications.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: _clearAllNotifications,
        backgroundColor: const Color(0xFF0b2240),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.clear_all),
        label: const Text('Clear All'),
      )
          : null,
    );
  }
}