import 'package:app_name/core/theme/app_colors.dart';
 import 'package:app_name/core/network/exception/exception.dart';
 import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
 import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visibility_detector/visibility_detector.dart';
part 'tools.freezed.dart';

int pageSize = 3;

abstract class PagingDataItem {
  dynamic get id;
}

@freezed
abstract class PaginatedData<T extends PagingDataItem> with _$PaginatedData<T> {
  const factory PaginatedData({
    required List<T> items,
    required int page,
    required bool hasMore,
  }) = _PaginatedData<T>;
}

abstract class PaginatedAsyncNotifier<T extends PagingDataItem>
    extends AutoDisposeAsyncNotifier<PaginatedData<T>> {
  Future<PaginatedData<T>> fetchNext(int page);

  Future<void> loadNext() async {
    final value = state.valueOrNull;

    if (value == null) {
      return;
    }

    if (state.unwrapPrevious().hasError) {
      state = AsyncValue.data(value);
      return;
    }

    if (value.hasMore) {
      state = AsyncLoading<PaginatedData<T>>().copyWithPrevious(state);

      state = await state.guardX(
        () async {
          final next = await fetchNext(value.page + 1);

          return value.copyWith(
            items: [...value.items, ...next.items],
            page: value.page + 1,
            hasMore: next.hasMore,
          );
        },
      );
    }
  }

  // create
  void createItem(T val) {
    final previousValue = state.requireValue;
//   call create method to effect user list
    //   ref.read(paginatedUserNotifierProvider.notifier).createItem(user);//

    state = AsyncValue.data(previousValue.copyWith(
      items: [...previousValue.items, val],
    ));
  }

  // update
  void updateItems(List<T> val) {
    final previousValue = state.requireValue;

    state = AsyncValue.data(previousValue.copyWith(items: val));
  }

  // update
  void updateItem(T val) {
    final previousValue = state.requireValue;

    state = AsyncValue.data(previousValue.copyWith(
      items: [
        for (final v in previousValue.items)
          if (v.id == val.id) val else v,
      ],
    ));
  }

  // delete
  void deleteItem(T val) {
    final previousValue = state.requireValue;

    state = AsyncValue.data(previousValue.copyWith(
      items: [
        for (final v in previousValue.items)
          if (v.id != val.id) v,
      ],
    ));
  }
}

abstract class PaginatedAsyncNotifierFamily<T extends PagingDataItem>
    extends AutoDisposeFamilyAsyncNotifier<PaginatedData<T>, String> {
  Future<PaginatedData<T>> fetchNext(int page);

  Future<void> loadNext() async {
    final value = state.valueOrNull;

    if (value == null) {
      return;
    }

    if (state.unwrapPrevious().hasError) {
      state = AsyncValue.data(value);
      return;
    }

    if (value.hasMore) {
      state = AsyncLoading<PaginatedData<T>>().copyWithPrevious(state);

      state = await state.guardX(
        () async {
          final next = await fetchNext(value.page + 1);

          return value.copyWith(
            items: [...value.items, ...next.items],
            page: value.page + 1,
            hasMore: next.hasMore,
          );
        },
      );
    }
  }

  // create
  void createItem(T val) {
    final previousValue = state.requireValue;
//   call create method to effect user list
    //   ref.read(paginatedUserNotifierProvider.notifier).createItem(user);//

    state = AsyncValue.data(previousValue.copyWith(
      items: [...previousValue.items, val],
    ));
  }

  // update
  void updateItem(T val) {
    final previousValue = state.requireValue;

    state = AsyncValue.data(previousValue.copyWith(
      items: [
        for (final v in previousValue.items)
          if (v.id == val.id) val else v,
      ],
    ));
  }

  // delete
  void deleteItem(T val) {
    final previousValue = state.requireValue;

    state = AsyncValue.data(previousValue.copyWith(
      items: [
        for (final v in previousValue.items)
          if (v.id != val.id) v,
      ],
    ));
  }
}

extension AsyncValueX<T> on AsyncValue<T> {
  R whenPlus<R>({
    bool skipLoadingOnReload = false,
    bool skipLoadingOnRefresh = false,
    bool skipError = false,
    bool skipErrorOnHasValue = true,
    required R Function(T data, bool hasError) data,
    required R Function(Object error, StackTrace stackTrace) error,
    required R Function() loading,
  }) {
    if (skipErrorOnHasValue) {
      if (hasValue && hasError) {
        return data(requireValue, true);
      }
    }

    return when(
      skipLoadingOnReload: skipLoadingOnReload,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipError: skipError,
      data: (d) => data(d, hasError),
      error: error,
      loading: loading,
    );
  }

  Future<AsyncValue<T>> guardX(Future<T> Function() future) async {
    try {
      return AsyncValue.data(await future());
    } on DioException catch (e, stack) {
      // here DioException is custom error handling implementing Exception Class.
      final error = ServerException(e);
      return AsyncValue<T>.error(error, stack).copyWithPrevious(this);
    } catch (err, stack) {
      return AsyncValue<T>.error("Something went wrong!", stack)
          .copyWithPrevious(this);
    }
  }
}

class BottomWidget extends StatelessWidget {
  final VoidCallback onScrollEnd;
  const BottomWidget({
    super.key,
    required this.onScrollEnd,
  });

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: key ?? const Key('Bottom'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1) {
          onScrollEnd();
        }
      },
      child: SpinKitPulsingGrid(
        color: AppColors.primary,
        size: 50 ,
      ),
    );
  }
}

class ErrorPagingWidget extends StatelessWidget {
  const ErrorPagingWidget({super.key, required this.retryCallback});

  final VoidCallback retryCallback;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Something went wrong"),
        TextButton(
          onPressed: retryCallback,
          child: const Text("Retry"),
        ),
      ],
    );
  }
}
