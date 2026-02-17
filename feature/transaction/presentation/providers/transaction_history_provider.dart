import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';
import 'package:app_name/feature/transaction/domain/usecases/get_transactions_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef TransactionItemDataListState = PaginatedData<TransactionItem>;

final transactionHistoryProvider =
    AutoDisposeAsyncNotifierProvider<_TransactionHistoryNotifier, TransactionItemDataListState>(
  _TransactionHistoryNotifier.new,
);

class _TransactionHistoryNotifier extends PaginatedAsyncNotifier<TransactionItem> {
  @override
  Future<TransactionItemDataListState> build() async {
    final useCase = ref.read(getTransactionsUseCaseProvider);
    final result = await useCase(QueryParams.from({'page': '1', 'size': '10'}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => TransactionItemDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (int.tryParse(r.data?.meta?.page ?? '1') ?? 1) < (r.data?.meta?.total ?? 0),
      ),
    );
  }

  @override
  Future<TransactionItemDataListState> fetchNext(int page) async {
    final useCase = ref.read(getTransactionsUseCaseProvider);
    final result = await useCase(QueryParams.from({'page': page, 'size': '10'}));

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => TransactionItemDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (int.tryParse(r.data?.meta?.page ?? '1') ?? 1) < (r.data?.meta?.total ?? 0),
      ),
    );
  }
}
