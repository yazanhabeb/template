import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:app_name/feature/notification/domain/usecases/get_notifications_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef NotificationItemDataListState = PaginatedData<NotificationItem>;

final notificationsProvider =
    AutoDisposeAsyncNotifierProvider<_NotificationsNotifier, NotificationItemDataListState>(
  _NotificationsNotifier.new,
);

class _NotificationsNotifier extends PaginatedAsyncNotifier<NotificationItem> {
  @override
  Future<NotificationItemDataListState> build() async {
    final useCase = ref.read(getNotificationsUseCaseProvider);
    final result = await useCase(QueryParams.from({'page': '1', 'size': '10'}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => NotificationItemDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (int.tryParse(r.data?.meta?.page ?? '1') ?? 1) < (r.data?.meta?.total ?? 0),
      ),
    );
  }

  @override
  Future<NotificationItemDataListState> fetchNext(int page) async {
    final useCase = ref.read(getNotificationsUseCaseProvider);
    final result = await useCase(QueryParams.from({'page': page, 'size': '10'}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => NotificationItemDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (int.tryParse(r.data?.meta?.page ?? '1') ?? 1) < (r.data?.meta?.total ?? 0),
      ),
    );
  }
}
