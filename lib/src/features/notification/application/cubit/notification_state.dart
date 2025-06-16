part of 'notification_cubit.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = _Initial;
  const factory NotificationState.loading() = _Loading;
  const factory NotificationState.loaded(List<AppNotification> notifications) = _Loaded;
  const factory NotificationState.newNotificationReceived(AppNotification newNotification) = _NewNotificationReceived;
  const factory NotificationState.error(String message) = _Error;
}
