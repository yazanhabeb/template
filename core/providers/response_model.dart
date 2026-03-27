import 'dart:async';
import 'dart:math';
import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/models/core_models/general_response_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/providers/errors_provider.dart';
import 'package:app_name/core/widgets/errors/empty_data_widget.dart';
import 'package:app_name/core/widgets/errors_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shimmer/shimmer.dart';

part 'response_model.g.dart';

typedef RepositoryCallBack<Model> = DataResponse<Model> Function({
  GeneralRequestModel? data,
  GeneralRequestModel? queryParameters,
});

/// 🔥 Notifier احترافي
@riverpod
class GeneralAsyncNotifier extends _$GeneralAsyncNotifier {
  int _page = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  /// 🔥 cancel system
  int _requestId = 0;

  /// ❌ لا تنفيذ تلقائي
  @override
  FutureOr<GeneralResponseModel?> build(RepositoryCallBack arg) {
    return null; // 🔥 idle state
  }

  bool get isIdle => state.value == null && !state.isLoading;

  Future<GeneralResponseModel?> request({
    GeneralRequestModel? data,
    GeneralRequestModel? queryParameters,
    bool paginated = false,
    bool refresh = false,
  }) async {
    /// 🔥 منع التكرار
    if (state.isLoading) return state.value;

    final currentRequestId = ++_requestId;

    if (refresh) {
      _page = 1;
      _hasMore = true;
    }

    if (!paginated) {
      state = const AsyncLoading();
    }

    try {
      final result = await arg(data: data, queryParameters: queryParameters);

      /// 🔥 cancel القديم
      if (currentRequestId != _requestId) return null;

      return result.fold(
        (failure) {
          FormErrorMapper.map(ref, failure); // 🔥
          throw failure.message;
        },
        (success) {
          final model = success.data as GeneralResponseModel;
          ref.read(formErrorsProvider.notifier).clear(); // 🔥
          if (currentRequestId == _requestId) {
            state = AsyncData(model);
          }

          return model;
        },
      );
    } catch (e, stack) {
      if (currentRequestId == _requestId) {
        if (ref.mounted) {
          state = AsyncError(e, stack);
        }
      }
      rethrow;
    }
  }

  Future<void> loadMore({GeneralRequestModel? queryParameters}) async {
    if (!_hasMore || _isLoadingMore || state.isLoading) return;

    _isLoadingMore = true;
    _page++;

    try {
      final result = await arg(queryParameters: queryParameters);

      result.fold(
        (failure) => _page--,
        (response) {
          final newData = response.data;

          if (newData is ListModel && (newData.data?.isEmpty ?? true)) {
            _hasMore = false;
          }
        },
      );
    } finally {
      _isLoadingMore = false;
    }
  }
}

typedef ModelBuilder<Model> = Widget Function(Model model);

class ResponseModel<Model extends GeneralResponseModel>
    extends ConsumerStatefulWidget {
  const ResponseModel({
    super.key,
    required this.requestCallBack,
    required this.builder,
    this.withNoDataWidget = true,
    this.useBuilderOnNoData = false,
    this.loadingWidget,
    this.onSuccess,
    this.onRefresh,
    this.onLoading,
    this.skeletonModel,
    this.initial,
  });

  final RepositoryCallBack requestCallBack;
  final ModelBuilder<Model> builder;
  final bool withNoDataWidget;
  final bool useBuilderOnNoData;
  final Widget? loadingWidget;
  final Widget? initial;
  final void Function(Model model)? onSuccess;
  final VoidCallback? onRefresh;
  final Function()? onLoading;
  final Model Function()? skeletonModel;

  @override
  ConsumerState<ResponseModel<Model>> createState() =>
      _ResponseModelState<Model>();
}

class _ResponseModelState<Model extends GeneralResponseModel>
    extends ConsumerState<ResponseModel<Model>> {
  late final provider = generalAsyncProvider(widget.requestCallBack);

  GeneralAsyncNotifier get _notifier => ref.read(provider.notifier);

  bool get _isLoading => ref.read(provider).isLoading;

  Future<void> _onRefresh() async {
    if (_isLoading) return;

    HapticFeedback.mediumImpact();

    widget.onRefresh?.call();
    await _notifier.request(refresh: true);
  }

  @override
  Widget build(BuildContext context) {
    final asyncState = ref.watch(provider);

    ref.listen(provider, (previous, next) {
      if (next.isLoading) widget.onLoading?.call();

      next.whenData((value) {
        if (value is Model) widget.onSuccess?.call(value);
      });
    });

    if (asyncState.error != null && !asyncState.isLoading) {
      return buildErrorWidget(asyncState.error!);
    }

    /// 🔥 idle (قبل أول request)
    if (asyncState.value == null && !asyncState.isLoading) {
      return widget.initial ?? const SizedBox();
    }

    return asyncState.when(
      data: (value) {
        if (value is ListModel && (value.data?.isEmpty ?? true)) {
          if (!widget.useBuilderOnNoData) {
            return widget.withNoDataWidget
                ? const NoDataWidget()
                : const SizedBox();
          }
        }

        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: _wrap(widget.builder(value as Model)),
        );
      },
      loading: () =>
          widget.loadingWidget ??
          AutoSkeleton(
            child: widget.builder(_fakeModel()),
          ),
      error: (error, stack) => buildErrorWidget(error),
    );
  }

  RefreshIndicator buildErrorWidget(Object error) {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: _wrap(
        ErrorsWidget(
          errorMessage: error.toString(),
          onTap: _onRefresh,
        ),
      ),
    );
  }

  Widget _wrap(Widget child) {
    if (child is ScrollView) return child;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: child,
      ),
    );
  }

  Model _fakeModel() {
    if (widget.skeletonModel != null) {
      return widget.skeletonModel!();
    }
    throw Exception("Provide skeletonModel");
  }
}

/// 🔥 Auto Skeleton احترافي
class AutoSkeleton extends StatelessWidget {
  final Widget child;
  final int count;

  const AutoSkeleton({
    super.key,
    required this.child,
    this.count = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: _convert(child),
    );
  }

  Widget _convert(Widget widget) {
    if (widget is Text) {
      return Container(
        height: 10,
        width: 120,
        margin: const EdgeInsets.symmetric(vertical: 4),
        color: Colors.white,
      );
    }

    if (widget is ListView) {
      return ListView.builder(
        itemCount: count,
        itemBuilder: (_, __) => _listItem(),
      );
    }

    if (widget is GridView) {
      return GridView.builder(
        gridDelegate: widget.gridDelegate,
        itemCount: count,
        itemBuilder: (_, __) => _gridItem(),
      );
    }

    if (widget is Row) {
      return Row(children: widget.children.map(_convert).toList());
    }

    if (widget is Column) {
      return Column(children: widget.children.map(_convert).toList());
    }

    if (widget is Container) {
      return Container(
        height: widget.constraints?.maxHeight ?? 16,
        width: widget.constraints?.maxWidth ?? double.infinity,
        margin: widget.margin,
        padding: widget.padding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: _child(widget.child),
      );
    }

    return const SizedBox(height: 10);
  }

  Widget _child(Widget? c) => c == null ? const SizedBox() : _convert(c);

  Widget _listItem() {
    final r = Random();
    double w(double max) => max * (0.5 + r.nextDouble() * 0.5);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 12, width: w(200), color: Colors.white),
                const SizedBox(height: 8),
                Container(height: 10, width: w(150), color: Colors.white),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _gridItem() {
    return Container(
      margin: const EdgeInsets.all(8),
      color: Colors.white,
    );
  }
}
