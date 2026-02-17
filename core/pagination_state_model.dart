import 'package:app_name/core/data_state_model.dart';
import 'package:flutter/material.dart';

import 'network/typedef.dart';

class PaginationStateModel<T> {
  final bool isEndPage;
  final String errorMessage;
  final int perPage;
  final ProviderStatus status;
  final List<T> list;
  final bool stopWhenEmptey;

  const PaginationStateModel({
    this.isEndPage = false,
    this.stopWhenEmptey = false,
    this.errorMessage = "",
    this.perPage = 1,
    this.status = ProviderStatus.init,
    this.list = const [],
  });

  PaginationStateModel<T> copyWith({
    bool? isEndPage,
    String? errorMessage,
    int? perPage,
    ProviderStatus? status,
    List<T>? list,
    bool? stopWhenEmptey,
  }) {
    return PaginationStateModel<T>(
      isEndPage: isEndPage ?? this.isEndPage,
      errorMessage: errorMessage ?? this.errorMessage,
      perPage: perPage ?? this.perPage,
      status: status ?? this.status,
      list: list ?? this.list,
      stopWhenEmptey: stopWhenEmptey ?? this.stopWhenEmptey,
    );
  }

  bool get isLoading =>
      (status == ProviderStatus.loading || status == ProviderStatus.init) &&
      list.isEmpty;

  bool get isFailed => status == ProviderStatus.failed && list.isEmpty;

  bool get isEmpty => status == ProviderStatus.success && list.isEmpty;

  bool get isSuccess => list.isNotEmpty;

  int get pageNumber => list.length ~/ perPage + 1;

  int get length => list.length;

  int listLength(int over) => list.length + (isEndPage ? 0 : over);

  PaginationStateModel<T> setLoading({required bool isReload}) => copyWith(
        list: isReload ? [] : list,
        status: ProviderStatus.loading,
      );

  PaginationStateModel<T> setFaild({required String errorMessage}) => copyWith(
        status: ProviderStatus.failed,
        errorMessage: errorMessage,
      );

  PaginationStateModel<T> setSuccess({required List<T> data, int? perPage}) =>
      copyWith(
        list: List.of(list)..addAll(data),
        perPage: perPage,
        isEndPage: stopWhenEmptey
            ? data.isEmpty
            : data.length < (perPage ?? this.perPage),
        status: ProviderStatus.success,
      );

  PaginationStateModel<T> resetData() => PaginationStateModel<T>(
        isEndPage: false,
        errorMessage: "",
        perPage: 1,
        status: ProviderStatus.init,
        list: [],
      );

  Widget builder({
    Widget? loadingWidget,
    Widget? emptyWidget,
    Widget? failedWidget,
    VoidCallback? onTapRetry,
    required Widget Function() successWidet,
  }) {
    if (failedWidget == null && onTapRetry == null) {
      throw ArgumentError(
          'Either failed widget or onTapRetry must be provided.');
    }

    if (isSuccess) {
      return successWidet();
    }
    if (isEmpty) {
      return emptyWidget ?? const EmptyDataWidget();
    }
    if (isLoading) {
      return loadingWidget ?? const LoadingCircular();
    } else {
      return failedWidget ??
          AppErrorComponent(
              //   error: errorMessage,
              // action: onTapRetry ?? () {},
              );
    }
  }

  Future<void> eventFunction<X>({
    required DataResponse<X> Function(int page) futureFunction,
    required Function(PaginationStateModel<T> newState) copyWithFuncion,
    required List<T> Function(X data) getData,
    required int Function(X data) getPerPage,
    required bool isReload,
    ValueChanged<X>? onSuccess,
    VoidCallback? onFailed,
    VoidCallback? onLoading,
    VoidCallback? onEnd,
  }) async {
    if (!isEndPage || isReload) {
      final newState = this.setLoading(isReload: isReload);
      copyWithFuncion(newState);
      final result = await futureFunction(
        newState.pageNumber,
      );
      result.fold(
        (l) {
          copyWithFuncion(
            newState.setFaild(errorMessage: l.message),
          );
          onFailed?.call();
        },
        (r) {
          copyWithFuncion(
            newState.setSuccess(
                data: getData(r.data!), perPage: getPerPage(r.data!)),
          );
          onSuccess?.call(r.data!);
        },
      );
    }
  }

  @override
  String toString() {
    return 'PaginationStateModel(isEndPage: $isEndPage, errorMessage: $errorMessage, perPage: $perPage, status: $status, list: $list, stopWhenEmptey: $stopWhenEmptey)';
  }

  T operator [](int index) => list[index];

  @override
  bool operator ==(covariant PaginationStateModel<T> other) {
    if (identical(this, other)) return true;

    return other.isEndPage == isEndPage &&
        other.errorMessage == errorMessage &&
        other.perPage == perPage &&
        other.status == status;
  }

  @override
  int get hashCode {
    return isEndPage.hashCode ^
        errorMessage.hashCode ^
        perPage.hashCode ^
        status.hashCode ^
        list.hashCode;
  }
}
