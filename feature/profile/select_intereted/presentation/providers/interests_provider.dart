import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/domain/usecases/get_interests_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. تعريف الحالة (State Alias)
typedef InterestItemDataListState = PaginatedData<InterestItem>;

// 2. تعريف المزود الرئيسي
final interestsProvider =
    AutoDisposeAsyncNotifierProvider<_InterestsNotifier, InterestItemDataListState>(
  _InterestsNotifier.new,
);

class _InterestsNotifier extends PaginatedAsyncNotifier<InterestItem> {
  
  @override
  Future<InterestItemDataListState> build() async {
    final useCase = ref.read(getInterestsUseCaseProvider);

    // استدعاء الصفحة الأولى مباشرة بمعايير ثابتة
    final result = await useCase(QueryParams.from({
      'page': '1', 
      'size': '15', // يمكنك زيادة الحجم بما أن الصفحة تعرض قائمة كاملة
      'lang': 'en', 
    }));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => InterestItemDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: _checkHasMore(r.data),
      ),
    );
  }

  @override
  Future<InterestItemDataListState> fetchNext(int page) async {
    final useCase = ref.read(getInterestsUseCaseProvider);

    final result = await useCase(QueryParams.from({
      'page': page, 
      'size': '15', 
      'lang': 'en', 
    }));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => InterestItemDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: _checkHasMore(r.data),
      ),
    );
  }

  bool _checkHasMore(InterestsResponseModel? response) {
    if (response?.meta == null) return false;
    int currentPage = int.parse(response?.meta?.page ?? '1');
    int totalItems = response?.meta?.total ?? 0;
    // إذا كان عدد العناصر المجلوبة حتى الآن أقل من المجموع الكلي
    return (currentPage * 15) < totalItems;
  }
}