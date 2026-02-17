import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/events_filter.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_events_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TypesEvents { active, upcoming, past }

final typesEventesProvider = StateProvider<TypesEvents>(
  (ref) => TypesEvents.active,
);

final eventsFilterProvider = StateProvider<EventsFilter>((ref) {
  return EventsFilter(
      page: '1',
      size: '10',
      startDateFrom:
          DateTime.now().subtract(Duration(days: 356)).toIso8601String(),
      startDateTo: DateTime.now().add(Duration(days: 356)).toIso8601String(),
      status: '1');
});

typedef EventDataListState = PaginatedData<EventDatum>;

final eventsProvider =
    AutoDisposeAsyncNotifierProvider<_EventsNotifier, EventDataListState>(
  _EventsNotifier.new,
);

class _EventsNotifier extends PaginatedAsyncNotifier<EventDatum> {
  @override
  Future<EventDataListState> build() async {
    final getEventsUseCase = ref.read(getEventsUseCaseProvider);
    final filter = ref.watch(eventsFilterProvider);

    final result = await getEventsUseCase(QueryParams.from(filter.toJson()));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => EventDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (r.data?.meta?.page ?? 1) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }

  @override
  Future<EventDataListState> fetchNext(int page) async {
    final getEventsUseCase = ref.read(getEventsUseCaseProvider);
    final filter =
        ref.read(eventsFilterProvider).copyWith(page: page.toString());

    final result = await getEventsUseCase(QueryParams.from(filter.toJson()));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => EventDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (page) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }
}
