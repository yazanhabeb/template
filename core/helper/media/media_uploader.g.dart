// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_uploader.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(uploadModelStreamProvider)
final uploadModelStreamProviderProvider = UploadModelStreamProviderProvider._();

final class UploadModelStreamProviderProvider extends $FunctionalProvider<
        AsyncValue<UploaderModel>, UploaderModel, Stream<UploaderModel>>
    with $FutureModifier<UploaderModel>, $StreamProvider<UploaderModel> {
  UploadModelStreamProviderProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'uploadModelStreamProviderProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$uploadModelStreamProviderHash();

  @$internal
  @override
  $StreamProviderElement<UploaderModel> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<UploaderModel> create(Ref ref) {
    return uploadModelStreamProvider(ref);
  }
}

String _$uploadModelStreamProviderHash() =>
    r'b4ccc78e814e027c18d496d23145fc304bc6bccd';

@ProviderFor(ImagesList)
final imagesListProvider = ImagesListProvider._();

final class ImagesListProvider
    extends $NotifierProvider<ImagesList, List<XFile>> {
  ImagesListProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'imagesListProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$imagesListHash();

  @$internal
  @override
  ImagesList create() => ImagesList();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<XFile> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<XFile>>(value),
    );
  }
}

String _$imagesListHash() => r'f0887e62a71c37ffd2dc2ae5755f43e300f3525a';

abstract class _$ImagesList extends $Notifier<List<XFile>> {
  List<XFile> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<XFile>, List<XFile>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<List<XFile>, List<XFile>>, List<XFile>, Object?, Object?>;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(FileUploader)
final fileUploaderProvider = FileUploaderFamily._();

final class FileUploaderProvider
    extends $AsyncNotifierProvider<FileUploader, UploaderModel> {
  FileUploaderProvider._(
      {required FileUploaderFamily super.from, required String super.argument})
      : super(
          retry: null,
          name: r'fileUploaderProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$fileUploaderHash();

  @override
  String toString() {
    return r'fileUploaderProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FileUploader create() => FileUploader();

  @override
  bool operator ==(Object other) {
    return other is FileUploaderProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fileUploaderHash() => r'd6e6bee2bb9d908e716424d8df7a04c4a3bca197';

final class FileUploaderFamily extends $Family
    with
        $ClassFamilyOverride<FileUploader, AsyncValue<UploaderModel>,
            UploaderModel, FutureOr<UploaderModel>, String> {
  FileUploaderFamily._()
      : super(
          retry: null,
          name: r'fileUploaderProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  FileUploaderProvider call(
    String path,
  ) =>
      FileUploaderProvider._(argument: path, from: this);

  @override
  String toString() => r'fileUploaderProvider';
}

abstract class _$FileUploader extends $AsyncNotifier<UploaderModel> {
  late final _$args = ref.$arg as String;
  String get path => _$args;

  FutureOr<UploaderModel> build(
    String path,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<UploaderModel>, UploaderModel>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<UploaderModel>, UploaderModel>,
        AsyncValue<UploaderModel>,
        Object?,
        Object?>;
    element.handleCreate(
        ref,
        () => build(
              _$args,
            ));
  }
}

@ProviderFor(MediaPicker)
final mediaPickerProvider = MediaPickerFamily._();

final class MediaPickerProvider
    extends $NotifierProvider<MediaPicker, List<XFile>> {
  MediaPickerProvider._(
      {required MediaPickerFamily super.from, required String super.argument})
      : super(
          retry: null,
          name: r'mediaPickerProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$mediaPickerHash();

  @override
  String toString() {
    return r'mediaPickerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MediaPicker create() => MediaPicker();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<XFile> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<XFile>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MediaPickerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mediaPickerHash() => r'b4d7158606d3074b8067bc871d6a47a1f1897906';

final class MediaPickerFamily extends $Family
    with
        $ClassFamilyOverride<MediaPicker, List<XFile>, List<XFile>, List<XFile>,
            String> {
  MediaPickerFamily._()
      : super(
          retry: null,
          name: r'mediaPickerProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  MediaPickerProvider call(
    String id,
  ) =>
      MediaPickerProvider._(argument: id, from: this);

  @override
  String toString() => r'mediaPickerProvider';
}

abstract class _$MediaPicker extends $Notifier<List<XFile>> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  List<XFile> build(
    String id,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<XFile>, List<XFile>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<List<XFile>, List<XFile>>, List<XFile>, Object?, Object?>;
    element.handleCreate(
        ref,
        () => build(
              _$args,
            ));
  }
}
