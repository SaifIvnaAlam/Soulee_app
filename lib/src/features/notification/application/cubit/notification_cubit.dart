import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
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
    emit(const NotificationState.loading());
    _notificationSubscription?.cancel();

    _notificationRepository.getNotificationsStream().pairwise().listen(
      (notificationLists) {
        final previousList = notificationLists.first;
        final newList = notificationLists.last;

        // Update the main list of notifications
        emit(NotificationState.loaded(newList));

        // Check if a new, unread notification has been added at the top
        if (newList.isNotEmpty && (previousList.isEmpty || newList.first.id != previousList.first.id)) {
          final newNotification = newList.first;
          // Only show if it's considered "new"
          if (!newNotification.read) {
            log('New notification detected: ${newNotification.id}');
            // Emit a state to trigger the local notification
            emit(NotificationState.newNotificationReceived(newNotification));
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

  @override
  Future<void> close() {
    _notificationSubscription?.cancel();
    return super.close();
  }
}
