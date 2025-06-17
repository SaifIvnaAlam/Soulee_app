import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/services/local_notification_service.dart';
import 'package:soulee/src/features/notification/infrastructure/notification_repository.dart';
import 'package:rxdart/rxdart.dart';
part 'notification_state.dart';
part 'notification_cubit.freezed.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepository _notificationRepository;
  final LocalNotificationService _localNotificationService;
  StreamSubscription? _notificationSubscription;

  NotificationCubit(this._notificationRepository, this._localNotificationService)
    : super(const NotificationState.initial());

  void startListening() {
    log('NotificationCubit: Starting to listen for notifications...');
    if (state is! _Loaded) {
      emit(const NotificationState.loading());
    }

    _notificationSubscription?.cancel();

    _notificationRepository.getNotificationsStream().pairwise().listen(
      (notificationLists) {
        final previousList = notificationLists.first;
        final newList = notificationLists.last;

        final unreadCount = newList.where((n) => !n.read).length;

        // Check if a new, unread notification has been added at the top
        if (newList.isNotEmpty && (previousList.isEmpty || newList.first.id != previousList.first.id)) {
          final newNotification = newList.first;
          if (!newNotification.read) {
            log('New notification detected: ${newNotification.id}');
            // Emit a SINGLE 'loaded' state that contains the new notification info.
            emit(
              NotificationState.loaded(
                notifications: newList,
                unreadCount: unreadCount,
                newNotification: newNotification,
              ),
            );
            return; // Exit after emitting
          }
        }
      },
      onError: (error) {
        log('Error in notification stream: $error');
        emit(NotificationState.error(error.toString()));
      },
    );
  }

  // Method to trigger the local notification display
  void showInAppNotification(AppNotification notif) {
    _localNotificationService.showNotification(notif: notif);
  }

  /// Mark all notification as "read"
  Future<void> markAllAsRead() async {
    final currentUserId = await HiveHelper.getCurrentUserId();
    if (currentUserId == null) return;

    final notificationsRef = FirebaseHelper.users.doc(currentUserId).collection('notifications');

    // Get all unread notifications
    final unreadSnapshot = await notificationsRef.where('read', isEqualTo: false).get();

    if (unreadSnapshot.docs.isEmpty) {
      log('No unread notifications to mark.');
      return;
    }

    // Create a batched write to update all of them in one go
    final batch = FirebaseFirestore.instance.batch();
    for (final doc in unreadSnapshot.docs) {
      batch.update(doc.reference, {'read': true});
    }

    await batch.commit();
    log('Marked ${unreadSnapshot.docs.length} notifications as read.');
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      await _notificationRepository.deleteNotification(notificationId);
    } catch (e) {
      log('Failed to delete notification from cubit: $e');
    }
  }

  @override
  Future<void> close() {
    _notificationSubscription?.cancel();
    return super.close();
  }
}
