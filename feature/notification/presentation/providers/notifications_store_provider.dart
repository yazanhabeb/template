import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final notificationsStoreProvider =
    NotifierProvider.autoDispose<NotificationsStore, List<NotificationItem>>(
  NotificationsStore.new,
);

class NotificationsStore extends Notifier<List<NotificationItem>> {
  @override
  List<NotificationItem> build() => [];

  void set(List<NotificationItem> items) {
    state = items;
  }

  void update(NotificationItem updated) {
    state = [
      for (final item in state)
        if (item.id == updated.id) updated else item
    ];
  }

  void toggleFavorite(int id) {
    state = [
      for (final item in state)
        if (item.id == id)
          item.copyWith(isFavorite: !(item.isFavorite ?? false))
        else
          item
    ];
  }
}

 