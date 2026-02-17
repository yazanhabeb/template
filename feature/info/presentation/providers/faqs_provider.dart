import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';
import 'package:app_name/feature/info/domain/usecases/get_faqs_usecase.dart';
 import 'package:flutter_riverpod/flutter_riverpod.dart';
final fagsFilterProvider = StateProvider.autoDispose<String>((ref) => '');
// -------------------------------------------------------------
// 1. (StateNotifierProvider)
// -------------------------------------------------------------
typedef FaqItemDataListState = PaginatedData<FaqItem>;

final faqsProvider =
    AutoDisposeAsyncNotifierProvider<_FaqsNotifier, FaqItemDataListState>(
  _FaqsNotifier.new,
);

// -------------------------------------------------------------
// 2.   (The Notifier Class)
// -------------------------------------------------------------

class _FaqsNotifier extends PaginatedAsyncNotifier<FaqItem> {
  @override
  Future<FaqItemDataListState> build() async {
    final useCase = ref.read(getFaqsUseCaseProvider);
    var filter = ref.watch(fagsFilterProvider);
    final result = await useCase(QueryParams.from(
        {'page': '1', 'size': '10', 'lang': 'en', 'search': filter}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => FaqItemDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore:
            int.parse(r.data?.meta?.page ?? '1') < ((r.data?.meta?.total ?? 0)),
      ),
    );
  }

  @override
  Future<FaqItemDataListState> fetchNext(int page) async {
    final useCase = ref.read(getFaqsUseCaseProvider);
    var filter = ref.read(fagsFilterProvider);
    final result = await useCase(QueryParams.from(
        {'page': page, 'size': '10', 'lang': 'en', 'search': filter}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => FaqItemDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore:
            int.parse(r.data?.meta?.page ?? '1') < ((r.data?.meta?.total ?? 0)),
      ),
    );
  }
}
