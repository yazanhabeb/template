import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_event_gifts_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef GiftDataListState = PaginatedData<GiftItem>;

final giftSectionProvider = AutoDisposeAsyncNotifierProviderFamily<
    _GiftNotifier, GiftDataListState, String>(
  _GiftNotifier.new,
);

class _GiftNotifier extends PaginatedAsyncNotifierFamily<GiftItem> {
  late String eventId;
  @override
  Future<GiftDataListState> build(String eventId) async {
    this.eventId = eventId;
    final getEventGiftsUseCase = ref.read(getEventGiftsUseCaseProvider);

    final queryParams = QueryParams.from({
      'page': '1',
      'size': '10',
    });

    final result = await getEventGiftsUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => GiftDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (r.data?.meta?.page ?? 1) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }

  @override
  Future<GiftDataListState> fetchNext(int page) async {
    final getEventGiftsUseCase = ref.read(getEventGiftsUseCaseProvider);

    final queryParams = QueryParams.from({
      'page': page.toString(),
      'size': '10',
    });

    final result = await getEventGiftsUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => GiftDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (page) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }
}
