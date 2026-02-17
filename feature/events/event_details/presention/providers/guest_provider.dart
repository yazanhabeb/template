import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/guest_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_event_guests_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef GuestDataListState = PaginatedData<GuestItem>;

final guestSectionProvider = AutoDisposeAsyncNotifierProviderFamily<
    _GuestNotifier, GuestDataListState, String>(
  _GuestNotifier.new,
);

class _GuestNotifier extends PaginatedAsyncNotifierFamily<GuestItem> {
  late String eventId;
  @override
  Future<GuestDataListState> build(String eventId) async {
    this.eventId = eventId;
    final getEventGuestsUseCase = ref.read(getEventGuestsUseCaseProvider);

    final queryParams = QueryParams.from({
      'page': '1',
      'size': '10',
    });

    final result = await getEventGuestsUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => GuestDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (r.data?.meta?.page ?? 1) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }

  @override
  Future<GuestDataListState> fetchNext(int page) async {
    final getEventGuestsUseCase = ref.read(getEventGuestsUseCaseProvider);

    final queryParams = QueryParams.from({
      'page': page.toString(),
      'size': '10',
    });

    final result = await getEventGuestsUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => GuestDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (page) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }
}
