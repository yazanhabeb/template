import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'network/typedef.dart';

enum ProviderStatus { loading, success, failed, init }

enum AuthStatus { loading, authed, failed, init, unAuthorized }

class DataStateModel<T> {
  final ProviderStatus status;
  final String message;
  final T data;
  final T _defultValue;

  const DataStateModel({
    this.status = ProviderStatus.init,
    this.message = "",
    required this.data,
    required T defultValue,
  }) : _defultValue = defultValue;

  const DataStateModel.setDefultValue({
    this.status = ProviderStatus.init,
    this.message = "",
    required T defultValue,
  })  : data = defultValue,
        _defultValue = defultValue;

  bool get isInit => status == ProviderStatus.init;

  bool get isLoading => status == ProviderStatus.loading;

  bool get isFailed => status == ProviderStatus.failed;

  bool get isSuccess => status == ProviderStatus.success;

  DataStateModel<T> setLoading() => copyWith(
        status: ProviderStatus.loading,
        data: _defultValue,
      );

  DataStateModel<T> setFaild({required String errorMessage}) =>
      copyWith(status: ProviderStatus.failed, errorMessage: errorMessage);

  DataStateModel<T> setSuccess({
    T? data,
    String? masseage,
  }) =>
      copyWith(data: data, status: ProviderStatus.success);

  DataStateModel<T> resetData() => DataStateModel<T>(
        status: ProviderStatus.init,
        message: "",
        data: _defultValue,
        defultValue: _defultValue,
      );

  void listenerFunction({
    VoidCallback? onLoading,
    VoidCallback? onFailed,
    required VoidCallback onSuccess,
  }) {
    if (status == ProviderStatus.loading) {
      onLoading?.call();
    } else if (status == ProviderStatus.failed) {
      onFailed?.call();
    } else if (status == ProviderStatus.success) {
      // if (message != "") Toaster.showText(text: message);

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
              //  error: message,
              //   action: onTapRetry ?? () {},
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
        onSuccess?.call(r.data!);
        copyWithFuncion(
          setSuccess(
            data: getData(r.data!),
            masseage: message,
          ),
        );
      },
    );
    onEnd?.call();
  }

  @override
  String toString() =>
      'DataStateModel(status: $status, errorMessage: $message, data: $data)';

  DataStateModel<T> copyWith({
    ProviderStatus? status,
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

class LoadingCircular extends StatelessWidget {
  const LoadingCircular({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class AppErrorComponent extends StatelessWidget {
  const AppErrorComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class EmptyDataWidget extends StatelessWidget {
  const EmptyDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
