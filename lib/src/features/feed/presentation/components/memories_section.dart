import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/services/local_notification_service.dart';
import 'package:soulee/src/features/memories/application/create_memories_cubit/create_memories_cubit.dart';

class MemoriesSection extends StatelessWidget {
  const MemoriesSection({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateMemoriesCubit, CreateMemoriesState>(
      listener: (context, state) {
        final localNotificationService = LocalNotificationService();

        state.mapOrNull(
          uploading: (uploadingState) async {
            await localNotificationService.showNotification(
              notif: AppNotification(
                id: 'uploading-${DateTime.now().millisecondsSinceEpoch}',
                senderUid: 'self',
                type: NotificationType.postPublished,
                createdAt: DateTime.now(),
                payload: NotificationPayload(title: 'Uploading Memory...', body: uploadingState.message),
              ),
            );
          },
          success: (value) async {
            // TODO append list

            await localNotificationService.showNotification(
              notif: AppNotification(
                id: 'success-${DateTime.now().millisecondsSinceEpoch}',
                senderUid: 'self',
                type: NotificationType.postPublished,
                createdAt: DateTime.now(),
                payload: NotificationPayload(title: 'Audio Published', body: value.message),
              ),
            );

            context.read<CreateMemoriesCubit>().clearState();
          },
          error: (value) async {
            await localNotificationService.showNotification(
              notif: AppNotification(
                id: 'error-${DateTime.now().millisecondsSinceEpoch}',
                senderUid: 'self',
                type: NotificationType.postPublished,
                createdAt: DateTime.now(),
                payload: NotificationPayload(title: 'Audio upload Failed', body: value.message),
              ),
            );

            context.read<CreateMemoriesCubit>().clearState();
          },
        );
      },
      child: Text('Memories'),
    );
  }
}
