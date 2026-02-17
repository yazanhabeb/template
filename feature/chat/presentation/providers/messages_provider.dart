import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart';
import 'package:app_name/feature/chat/domain/usecases/get_event_messages_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef MessageItemDataListState = PaginatedData<MessageItem>;

final messagesProvider = AutoDisposeAsyncNotifierProviderFamily<
    _MessagesNotifier, MessageItemDataListState, String>(
  _MessagesNotifier.new,
);

class _MessagesNotifier extends PaginatedAsyncNotifierFamily<MessageItem> {
  @override
  Future<MessageItemDataListState> build(String arg) async {
    final useCase = ref.read(getEventMessagesUseCaseProvider);

    final result = await useCase(
      arg,
      QueryParams.from({
        'page': '1',
        'size': '15',
      }),
    );

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => MessageItemDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: _checkHasMore(r.data),
      ),
    );
  }

  @override
  Future<MessageItemDataListState> fetchNext(int page) async {
    final useCase = ref.read(getEventMessagesUseCaseProvider);

    final result = await useCase(
      arg,
      QueryParams.from({
        'page': page,
        'size': '15',
      }),
    );

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => MessageItemDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: _checkHasMore(r.data),
      ),
    );
  }

  bool _checkHasMore(MessagesResponseModel? response) {
    if (response?.meta == null) return false;
    int currentPage = response?.meta?.page ?? 1;
    int totalItems = response?.meta?.total ?? 0;
    return (currentPage * 15) < totalItems;
  }
}
