import 'package:flutter/material.dart';
import 'package:soulee/src/features/notification/component/notification_card.dart';
import 'package:soulee/src/features/notification/domain/models/notification_model.dart';
import 'package:soulee/src/features/notification/presentation/empty_notification_page.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key, this.notifications = const []});

  final List<NotificationModel> notifications;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body:
          notifications.isEmpty
              ? EmptyNotificationPage()
              : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: notifications.length,
                itemBuilder: (context, index) => NotificationCard(notification: notifications[index]),
              ),
    );
  }
}
