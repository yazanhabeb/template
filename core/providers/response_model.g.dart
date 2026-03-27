// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 🔥 Notifier احترافي

@ProviderFor(GeneralAsyncNotifier)
final generalAsyncProvider = GeneralAsyncNotifierFamily._();

/// 🔥 Notifier احترافي
final class GeneralAsyncNotifierProvider extends $AsyncNotifierProvider<
    GeneralAsyncNotifier, GeneralResponseModel?> {
  /// 🔥 Notifier احترافي
  GeneralAsyncNotifierProvider._(
      {required GeneralAsyncNotifierFamily super.from,
      required RepositoryCallBack<dynamic> super.argument})
      : super(
          retry: null,
          name: r'generalAsyncProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$generalAsyncNotifierHash();

  @override
  String toString() {
    return r'generalAsyncProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  GeneralAsyncNotifier create() => GeneralAsyncNotifier();

  @override
  bool operator ==(Object other) {
    return other is GeneralAsyncNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$generalAsyncNotifierHash() =>
    r'c7f2c81f954d6df6fde507b785fa9ab4988f5b35';

/// 🔥 Notifier احترافي

final class GeneralAsyncNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
            GeneralAsyncNotifier,
            AsyncValue<GeneralResponseModel?>,
            GeneralResponseModel?,
            FutureOr<GeneralResponseModel?>,
            RepositoryCallBack<dynamic>> {
  GeneralAsyncNotifierFamily._()
      : super(
          retry: null,
          name: r'generalAsyncProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  /// 🔥 Notifier احترافي

  GeneralAsyncNotifierProvider call(
    RepositoryCallBack<dynamic> arg,
  ) =>
      GeneralAsyncNotifierProvider._(argument: arg, from: this);

  @override
  String toString() => r'generalAsyncProvider';
}

/// 🔥 Notifier احترافي

abstract class _$GeneralAsyncNotifier
    extends $AsyncNotifier<GeneralResponseModel?> {
  late final _$args = ref.$arg as RepositoryCallBack<dynamic>;
  RepositoryCallBack<dynamic> get arg => _$args;

  FutureOr<GeneralResponseModel?> build(
    RepositoryCallBack<dynamic> arg,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref
        as $Ref<AsyncValue<GeneralResponseModel?>, GeneralResponseModel?>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<GeneralResponseModel?>, GeneralResponseModel?>,
        AsyncValue<GeneralResponseModel?>,
        Object?,
        Object?>;
    element.handleCreate(
        ref,
        () => build(
              _$args,
            ));
  }
}
