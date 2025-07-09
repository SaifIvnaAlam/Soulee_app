import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/services/local_notification_service.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';
import 'package:soulee/src/features/memories/application/create_memories_cubit/create_memories_cubit.dart';
import 'package:soulee/src/features/memories/application/fetch_memories_cubit/fetch_memories_cubit.dart';

class MemoriesOnFeed extends StatelessWidget {
  const MemoriesOnFeed({super.key});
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
      child: BlocBuilder<FetchMemoriesCubit, FetchMemoriesState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            loaded: (memories) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Memories',
                          style: AppTextStyles.appBarTitle.copyWith(fontSize: 18.sp, fontWeight: FontWeight.w700),
                        ),
                        // TextButton(
                        //   onPressed: () {
                        //     context.pushNamed(SoundsAndPodcastPage.route, extra: memories);
                        //   },
                        //   child: Text(
                        //     'See More',
                        //     style: AppTextStyles.appBarTitle.copyWith(
                        //       fontSize: 14.sp,
                        //       fontWeight: FontWeight.w400,
                        //       color: Colors.black,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(
                      height: 185.h,
                      child: ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: memories.length >= 4 ? 4 : memories.length,
                        itemBuilder: (context, index) {
                          final memory = memories[index];
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(10.r),
                            child: AppImageViewer(memory.attachment?.first ?? '', width: 130.w),
                          );
                        },
                        separatorBuilder: (_, _) => SizedBox(height: 10.w),
                      ),
                    ),
                  ],
                ),
              );
            },
            empty: () => const SizedBox.shrink(),
            error: (message) => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
