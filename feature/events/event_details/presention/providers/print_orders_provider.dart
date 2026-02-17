import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/print_request_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_print_requests_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef PrintOrdersDataListState = PaginatedData<PrintRequestItem>;

final giftSectionProvider = AutoDisposeAsyncNotifierProviderFamily<
    _PrintOrdersNotifier, PrintOrdersDataListState, String>(
  _PrintOrdersNotifier.new,
);

class _PrintOrdersNotifier extends PaginatedAsyncNotifierFamily<PrintRequestItem> {
  late String eventId;
  @override
  Future<PrintOrdersDataListState> build(String eventId) async {
    this.eventId = eventId;
    final getPrintRequestsUseCase = ref.read(getPrintRequestsUseCaseProvider);

    final queryParams = QueryParams.from({
      'page': '1',
      'size': '10',
    });

    final result = await getPrintRequestsUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => PrintOrdersDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (r.data?.meta?.page ?? 1) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }

  @override
  Future<PrintOrdersDataListState> fetchNext(int page) async {
    final getPrintRequestsUseCase = ref.read(getPrintRequestsUseCaseProvider);

    final queryParams = QueryParams.from({
      'page': page.toString(),
      'size': '10',
    });

    final result = await getPrintRequestsUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => PrintOrdersDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (page) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }
}
