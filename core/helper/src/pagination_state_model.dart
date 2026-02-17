import 'package:flutter/material.dart';
 
import 'typedef.dart';
/*
class PaginationStateModel<T> {
  final bool isEndPage;
  final String errorMessage;
  final int perPage;
  final BlocStatus status;
  final List<T> list;
  final bool stopWhenEmptey;

  const PaginationStateModel({
    this.isEndPage = false,
    this.stopWhenEmptey = false,
    this.errorMessage = "",
    this.perPage = 1,
    this.status = BlocStatus.init,
    this.list = const [],
  });

  PaginationStateModel<T> copyWith({
    bool? isEndPage,
    String? errorMessage,
    int? perPage,
    BlocStatus? status,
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
      (status == BlocStatus.loading || status == BlocStatus.init) &&
      list.isEmpty;

  bool get isFailed => status == BlocStatus.failed && list.isEmpty;

  bool get isEmpty => status == BlocStatus.success && list.isEmpty;

  bool get isSuccess => list.isNotEmpty;

  int get pageNumber => list.length ~/ perPage + 1;

  int get length => list.length;

  int listLength(int over) => list.length + (isEndPage ? 0 : over);

  PaginationStateModel<T> setLoading({required bool isReload}) => copyWith(
        list: isReload ? [] : list,
        status: BlocStatus.loading,
      );

  PaginationStateModel<T> setFaild({required String errorMessage}) => copyWith(
        status: BlocStatus.failed,
        errorMessage: errorMessage,
      );

  PaginationStateModel<T> setSuccess({required List<T> data, int? perPage}) =>
      copyWith(
        list: List.of(list)..addAll(data),
        perPage: perPage,
        isEndPage: stopWhenEmptey
            ? data.isEmpty
            : data.length < (perPage ?? this.perPage),
        status: BlocStatus.success,
      );

  PaginationStateModel<T> resetData() => PaginationStateModel<T>(
        isEndPage: false,
        errorMessage: "",
        perPage: 1,
        status: BlocStatus.init,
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
            error: errorMessage,
            action: onTapRetry ?? () {},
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
            newState.setSuccess(data: getData(r), perPage: getPerPage(r)),
          );
          onSuccess?.call(r);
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
*/