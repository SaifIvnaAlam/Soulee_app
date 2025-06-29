import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_pic_blob.dart';
import 'package:soulee/src/features/notification/application/cubit/notification_cubit.dart';
import '../../../core/helpers/helpers.dart';
import 'empty_notification_page.dart';
import '../../../core/domain/app_notification.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return const Scaffold(body: Center(child: Text('Please sign in to view notifications')));
    }

    final notifQuery = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser.uid)
        .collection('notifications')
        // comment this line while debugging if you suspect createdAt issues
        .orderBy('createdAt', descending: true);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: Row(
          children: [
            Expanded(child: const Text('Notifications')),
            TextButton(
              onPressed: () {
                context.read<NotificationCubit>().markAllAsRead();
              },
              child: Row(children: [Icon(Icons.check), Text('Mark as Read')]),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: notifQuery.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Firestore error:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          debugPrint('🔔 Fetched ${docs.length} notifications');

          if (docs.isEmpty) {
            return const EmptyNotificationPage();
          }

          final notifications =
              docs.map((d) {
                final data = d.data();
                data['id'] = data['id'] ?? d.id; // guarantee id
                return AppNotification.fromMap(data);
              }).toList();

          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemCount: notifications.length,
            separatorBuilder: (_, _) => SizedBox(height: 8),
            itemBuilder: (_, i) {
              final notif = notifications[i];
              return Dismissible(
                key: Key(notif.id),
                onDismissed: (_) {
                  //delete notification
                  notifications.removeAt(i);
                  context.read<NotificationCubit>().deleteNotification(notif.id);
                },
                // confirmDismiss: (_) async {
                //   //TODO: confirm before delete
                // },
                background: DecoratedBox(
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        spacing: 6,
                        children: [
                          Text('Delete', style: TextStyle(color: Colors.white)),
                          Icon(Icons.delete, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ),
                direction: DismissDirection.endToStart,
                child: Column(
                  // alignment: Alignment.topRight,
                  children: [
                    ListTile(
                      onTap: () {
                        //TODO route, read=true

                        context.read<NotificationCubit>().markAsRead(notif.id);
                      },
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      tileColor: notif.read ? Colors.transparent : AppColors.primaryColor.withValues(alpha: 0.12),
                      // leading: AppImageViewer(notif.payload.image, isCircle: true, height: 48, width: 48),
                      leading: ProfilePicBlob(profilePicUrl: notif.payload.image, size: 48),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              Helpers.getTimeAgo(notif.createdAt.toString()),
                              style: TextStyle(color: Colors.grey),
                              textAlign: TextAlign.end,
                            ),
                          ),
                          Text(notif.payload.title, style: const TextStyle(fontWeight: FontWeight.w600), maxLines: 3),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Visibility(
                            visible: notif.payload.body.isNotEmpty,
                            child: Text(
                              notif.payload.body,
                              style: const TextStyle(fontWeight: FontWeight.normal),
                              maxLines: 5,
                            ),
                          ),
                          Visibility(
                            visible: notif.type.name == NotificationType.knotRequest.name,
                            child: Row(
                              spacing: 8,
                              children: [
                                AppButton(onTap: () {}, label: 'Reject', isOutlined: true),
                                AppButton(onTap: () {}, label: 'Accept', isOutlined: false),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
