import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/data/models/gifts_response_model.dart';
import 'package:app_name/feature/gifts/domain/usecases/get_gifts_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef GiftItemDataListState = PaginatedData<GiftItem>;

final giftsTotalsProvider = StateProvider.autoDispose<GiftsTotals?>((ref) => null);

final giftsProvider =
    AutoDisposeAsyncNotifierProvider<_GiftsNotifier, GiftItemDataListState>(
  _GiftsNotifier.new,
);

class _GiftsNotifier extends PaginatedAsyncNotifier<GiftItem> {
  @override
  Future<GiftItemDataListState> build() async {
    final useCase = ref.read(getGiftsUseCaseProvider);
    final result = await useCase(QueryParams.from(
        {'page': '1', 'size': '10'}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) {
        ref.read(giftsTotalsProvider.notifier).state = r.data?.data?.totals;
        return GiftItemDataListState(
          items: r.data?.data?.list ?? [],
          page: r.data?.meta?.page ?? 1,
          hasMore: (r.data?.meta?.page ?? 1) < (r.data?.meta?.total ?? 0),
        );
      },
    );
  }

  @override
  Future<GiftItemDataListState> fetchNext(int page) async {
    final useCase = ref.read(getGiftsUseCaseProvider);
    final result = await useCase(QueryParams.from(
        {'page': page, 'size': '10'}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) {
        ref.read(giftsTotalsProvider.notifier).state = r.data?.data?.totals;
        return GiftItemDataListState(
          items: r.data?.data?.list ?? [],
          page: page,
          hasMore: (r.data?.meta?.page ?? 1) < (r.data?.meta?.total ?? 0),
        );
      },
    );
  }
}
