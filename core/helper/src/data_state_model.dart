import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
 
import 'typedef.dart';
/*
class DataStateModel<T> {
  final BlocStatus status;
  final String message;
  final T data;
  final T _defultValue;

  const DataStateModel({
    this.status = BlocStatus.init,
    this.message = "",
    required this.data,
    required T defultValue,
  }) : _defultValue = defultValue;

  const DataStateModel.setDefultValue({
    this.status = BlocStatus.init,
    this.message = "",
    required T defultValue,
  })  : data = defultValue,
        _defultValue = defultValue;

  bool get isInit => status == BlocStatus.init;

  bool get isLoading =>
      status == BlocStatus.loading || status == BlocStatus.init;

  bool get isFailed => status == BlocStatus.failed;

  bool get isSuccess => status == BlocStatus.success;

  DataStateModel<T> setLoading() => copyWith(
        status: BlocStatus.loading,
        data: _defultValue,
      );

  DataStateModel<T> setFaild({required String errorMessage}) =>
      copyWith(status: BlocStatus.failed, errorMessage: errorMessage);

  DataStateModel<T> setSuccess({
    T? data,
    String? masseage,
  }) =>
      copyWith(data: data, status: BlocStatus.success);

  DataStateModel<T> resetData() => DataStateModel<T>(
        status: BlocStatus.init,
        message: "",
        data: _defultValue,
        defultValue: _defultValue,
      );

  void listenerFunction({
    VoidCallback? onLoading,
    VoidCallback? onFailed,
    required VoidCallback onSuccess,
  }) {
    if (status == BlocStatus.loading) {
      Toaster.showLoading();
      onLoading?.call();
    } else if (status == BlocStatus.failed) {
      Toaster.showText(text: message);
      Toaster.closeAllLoading();
      onFailed?.call();
    } else if (status == BlocStatus.success) {
      // if (message != "") Toaster.showText(text: message);
      Toaster.closeAllLoading();
      onSuccess();
    }
  }

  Widget builder({
    Widget? loadingWidget,
    Widget? failedWidget,
    VoidCallback? onTapRetry,
    required Widget Function(T data) onSuccess,
  }) {
    if (failedWidget == null && onTapRetry == null) {
      throw ArgumentError(
          'Either failed widget or onTapRetry must be provided.');
    }

    if (isSuccess) {
      return onSuccess(data);
    }
    if (isLoading) {
      return loadingWidget ?? const LoadingCircular();
    } else {
      return failedWidget ??
          AppErrorComponent(
            error: message,
            action: onTapRetry ?? () {},
          );
    }
  }

  Future<void> eventFunction<X>({
    required DataResponse<X> Function() futureFunction,
    required Function(DataStateModel<T> newState) copyWithFuncion,
    required T Function(X data) getData,
    ValueChanged<X>? onSuccess,
    VoidCallback? onFailed,
    VoidCallback? onLoading,
    VoidCallback? onEnd,
  }) async {
    copyWithFuncion(this.setLoading());
    onLoading?.call();
    final result = await futureFunction();
    result.fold(
      (l) {
        copyWithFuncion(this.setFaild(errorMessage: l.message));
        onFailed?.call();
      },
      (r) {
        copyWithFuncion(
          this.setSuccess(
            data: getData(r),
            masseage: message,
          ),
        );
        onSuccess?.call(r);
      },
    );
    onEnd?.call();
  }

  @override
  String toString() =>
      'DataStateModel(status: $status, errorMessage: $message, data: $data)';

  DataStateModel<T> copyWith({
    BlocStatus? status,
    String? errorMessage,
    T? data,
  }) {
    return DataStateModel<T>(
      status: status ?? this.status,
      message: errorMessage ?? this.message,
      data: data ?? this.data,
      defultValue: _defultValue,
    );
  }

  @override
  bool operator ==(covariant DataStateModel<T> other) {
    if (identical(this, other)) return true;

    return other.status == status &&
        other.message == message &&
        other.data == data &&
        other._defultValue == _defultValue;
  }

  @override
  int get hashCode {
    return status.hashCode ^
        message.hashCode ^
        data.hashCode ^
        _defultValue.hashCode;
  }
}
*/