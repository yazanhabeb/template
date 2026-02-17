// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  MediaMeta? get meta;
  @JsonKey(name: "data")
  List<MediaItem>? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of MediaResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MediaResponseModelCopyWith<MediaResponseModel> get copyWith =>
      _$MediaResponseModelCopyWithImpl<MediaResponseModel>(
          this as MediaResponseModel, _$identity);

  /// Serializes this MediaResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MediaResponseModel &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      success,
      code,
      message,
      meta,
      const DeepCollectionEquality().hash(data),
      const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'MediaResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $MediaResponseModelCopyWith<$Res> {
  factory $MediaResponseModelCopyWith(
          MediaResponseModel value, $Res Function(MediaResponseModel) _then) =
      _$MediaResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") MediaMeta? meta,
      @JsonKey(name: "data") List<MediaItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  $MediaMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class _$MediaResponseModelCopyWithImpl<$Res>
    implements $MediaResponseModelCopyWith<$Res> {
  _$MediaResponseModelCopyWithImpl(this._self, this._then);

  final MediaResponseModel _self;
  final $Res Function(MediaResponseModel) _then;

  /// Create a copy of MediaResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? code = freezed,
    Object? message = freezed,
    Object? meta = freezed,
    Object? data = freezed,
    Object? errors = freezed,
  }) {
    return _then(_self.copyWith(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      meta: freezed == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as MediaMeta?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<MediaItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of MediaResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MediaMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $MediaMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MediaResponseModel].
extension MediaResponseModelPatterns on MediaResponseModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MediaResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MediaResponseModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_MediaResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaResponseModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MediaResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaResponseModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: "success") bool? success,
            @JsonKey(name: "code") int? code,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "meta") MediaMeta? meta,
            @JsonKey(name: "data") List<MediaItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MediaResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: "success") bool? success,
            @JsonKey(name: "code") int? code,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "meta") MediaMeta? meta,
            @JsonKey(name: "data") List<MediaItem>? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaResponseModel():
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: "success") bool? success,
            @JsonKey(name: "code") int? code,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "meta") MediaMeta? meta,
            @JsonKey(name: "data") List<MediaItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MediaResponseModel implements MediaResponseModel {
  const _MediaResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") final List<MediaItem>? data,
      @JsonKey(name: "errors") this.errors})
      : _data = data;
  factory _MediaResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MediaResponseModelFromJson(json);

  @override
  @JsonKey(name: "success")
  final bool? success;
  @override
  @JsonKey(name: "code")
  final int? code;
  @override
  @JsonKey(name: "message")
  final String? message;
  @override
  @JsonKey(name: "meta")
  final MediaMeta? meta;
  final List<MediaItem>? _data;
  @override
  @JsonKey(name: "data")
  List<MediaItem>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of MediaResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MediaResponseModelCopyWith<_MediaResponseModel> get copyWith =>
      __$MediaResponseModelCopyWithImpl<_MediaResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MediaResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MediaResponseModel &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      success,
      code,
      message,
      meta,
      const DeepCollectionEquality().hash(_data),
      const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'MediaResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$MediaResponseModelCopyWith<$Res>
    implements $MediaResponseModelCopyWith<$Res> {
  factory _$MediaResponseModelCopyWith(
          _MediaResponseModel value, $Res Function(_MediaResponseModel) _then) =
      __$MediaResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") MediaMeta? meta,
      @JsonKey(name: "data") List<MediaItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $MediaMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class __$MediaResponseModelCopyWithImpl<$Res>
    implements _$MediaResponseModelCopyWith<$Res> {
  __$MediaResponseModelCopyWithImpl(this._self, this._then);

  final _MediaResponseModel _self;
  final $Res Function(_MediaResponseModel) _then;

  /// Create a copy of MediaResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? success = freezed,
    Object? code = freezed,
    Object? message = freezed,
    Object? meta = freezed,
    Object? data = freezed,
    Object? errors = freezed,
  }) {
    return _then(_MediaResponseModel(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      meta: freezed == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as MediaMeta?,
      data: freezed == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<MediaItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of MediaResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MediaMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $MediaMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$MediaItem {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "mediaId")
  String? get mediaId;
  @JsonKey(name: "type")
  String? get type;
  @JsonKey(name: "durationSeconds")
  int? get durationSeconds;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "updatedAt")
  DateTime? get updatedAt;

  /// Create a copy of MediaItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MediaItemCopyWith<MediaItem> get copyWith =>
      _$MediaItemCopyWithImpl<MediaItem>(this as MediaItem, _$identity);

  /// Serializes this MediaItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MediaItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mediaId, mediaId) || other.mediaId == mediaId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, mediaId, type,
      durationSeconds, message, createdAt, updatedAt);

  @override
  String toString() {
    return 'MediaItem(id: $id, mediaId: $mediaId, type: $type, durationSeconds: $durationSeconds, message: $message, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $MediaItemCopyWith<$Res> {
  factory $MediaItemCopyWith(MediaItem value, $Res Function(MediaItem) _then) =
      _$MediaItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "mediaId") String? mediaId,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "durationSeconds") int? durationSeconds,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
}

/// @nodoc
class _$MediaItemCopyWithImpl<$Res> implements $MediaItemCopyWith<$Res> {
  _$MediaItemCopyWithImpl(this._self, this._then);

  final MediaItem _self;
  final $Res Function(MediaItem) _then;

  /// Create a copy of MediaItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? mediaId = freezed,
    Object? type = freezed,
    Object? durationSeconds = freezed,
    Object? message = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      mediaId: freezed == mediaId
          ? _self.mediaId
          : mediaId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      durationSeconds: freezed == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MediaItem].
extension MediaItemPatterns on MediaItem {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MediaItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MediaItem() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_MediaItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaItem():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MediaItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaItem() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: "id") String? id,
            @JsonKey(name: "mediaId") String? mediaId,
            @JsonKey(name: "type") String? type,
            @JsonKey(name: "durationSeconds") int? durationSeconds,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MediaItem() when $default != null:
        return $default(
            _that.id,
            _that.mediaId,
            _that.type,
            _that.durationSeconds,
            _that.message,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: "id") String? id,
            @JsonKey(name: "mediaId") String? mediaId,
            @JsonKey(name: "type") String? type,
            @JsonKey(name: "durationSeconds") int? durationSeconds,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaItem():
        return $default(
            _that.id,
            _that.mediaId,
            _that.type,
            _that.durationSeconds,
            _that.message,
            _that.createdAt,
            _that.updatedAt);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: "id") String? id,
            @JsonKey(name: "mediaId") String? mediaId,
            @JsonKey(name: "type") String? type,
            @JsonKey(name: "durationSeconds") int? durationSeconds,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaItem() when $default != null:
        return $default(
            _that.id,
            _that.mediaId,
            _that.type,
            _that.durationSeconds,
            _that.message,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MediaItem implements MediaItem {
  const _MediaItem(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "mediaId") this.mediaId,
      @JsonKey(name: "type") this.type,
      @JsonKey(name: "durationSeconds") this.durationSeconds,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "updatedAt") this.updatedAt});
  factory _MediaItem.fromJson(Map<String, dynamic> json) =>
      _$MediaItemFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "mediaId")
  final String? mediaId;
  @override
  @JsonKey(name: "type")
  final String? type;
  @override
  @JsonKey(name: "durationSeconds")
  final int? durationSeconds;
  @override
  @JsonKey(name: "message")
  final String? message;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updatedAt")
  final DateTime? updatedAt;

  /// Create a copy of MediaItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MediaItemCopyWith<_MediaItem> get copyWith =>
      __$MediaItemCopyWithImpl<_MediaItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MediaItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MediaItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mediaId, mediaId) || other.mediaId == mediaId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, mediaId, type,
      durationSeconds, message, createdAt, updatedAt);

  @override
  String toString() {
    return 'MediaItem(id: $id, mediaId: $mediaId, type: $type, durationSeconds: $durationSeconds, message: $message, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$MediaItemCopyWith<$Res>
    implements $MediaItemCopyWith<$Res> {
  factory _$MediaItemCopyWith(
          _MediaItem value, $Res Function(_MediaItem) _then) =
      __$MediaItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "mediaId") String? mediaId,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "durationSeconds") int? durationSeconds,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
}

/// @nodoc
class __$MediaItemCopyWithImpl<$Res> implements _$MediaItemCopyWith<$Res> {
  __$MediaItemCopyWithImpl(this._self, this._then);

  final _MediaItem _self;
  final $Res Function(_MediaItem) _then;

  /// Create a copy of MediaItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? mediaId = freezed,
    Object? type = freezed,
    Object? durationSeconds = freezed,
    Object? message = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_MediaItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      mediaId: freezed == mediaId
          ? _self.mediaId
          : mediaId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      durationSeconds: freezed == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
mixin _$MediaMeta {
  @JsonKey(name: "total")
  int? get total;
  @JsonKey(name: "page")
  int? get page;
  @JsonKey(name: "size")
  int? get size;

  /// Create a copy of MediaMeta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MediaMetaCopyWith<MediaMeta> get copyWith =>
      _$MediaMetaCopyWithImpl<MediaMeta>(this as MediaMeta, _$identity);

  /// Serializes this MediaMeta to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MediaMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'MediaMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class $MediaMetaCopyWith<$Res> {
  factory $MediaMetaCopyWith(MediaMeta value, $Res Function(MediaMeta) _then) =
      _$MediaMetaCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class _$MediaMetaCopyWithImpl<$Res> implements $MediaMetaCopyWith<$Res> {
  _$MediaMetaCopyWithImpl(this._self, this._then);

  final MediaMeta _self;
  final $Res Function(MediaMeta) _then;

  /// Create a copy of MediaMeta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = freezed,
    Object? page = freezed,
    Object? size = freezed,
  }) {
    return _then(_self.copyWith(
      total: freezed == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MediaMeta].
extension MediaMetaPatterns on MediaMeta {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MediaMeta value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MediaMeta() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_MediaMeta value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaMeta():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MediaMeta value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaMeta() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(@JsonKey(name: "total") int? total,
            @JsonKey(name: "page") int? page, @JsonKey(name: "size") int? size)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MediaMeta() when $default != null:
        return $default(_that.total, _that.page, _that.size);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(@JsonKey(name: "total") int? total,
            @JsonKey(name: "page") int? page, @JsonKey(name: "size") int? size)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaMeta():
        return $default(_that.total, _that.page, _that.size);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(@JsonKey(name: "total") int? total,
            @JsonKey(name: "page") int? page, @JsonKey(name: "size") int? size)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MediaMeta() when $default != null:
        return $default(_that.total, _that.page, _that.size);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MediaMeta implements MediaMeta {
  const _MediaMeta(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "page") this.page,
      @JsonKey(name: "size") this.size});
  factory _MediaMeta.fromJson(Map<String, dynamic> json) =>
      _$MediaMetaFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "page")
  final int? page;
  @override
  @JsonKey(name: "size")
  final int? size;

  /// Create a copy of MediaMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MediaMetaCopyWith<_MediaMeta> get copyWith =>
      __$MediaMetaCopyWithImpl<_MediaMeta>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MediaMetaToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MediaMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'MediaMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class _$MediaMetaCopyWith<$Res>
    implements $MediaMetaCopyWith<$Res> {
  factory _$MediaMetaCopyWith(
          _MediaMeta value, $Res Function(_MediaMeta) _then) =
      __$MediaMetaCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class __$MediaMetaCopyWithImpl<$Res> implements _$MediaMetaCopyWith<$Res> {
  __$MediaMetaCopyWithImpl(this._self, this._then);

  final _MediaMeta _self;
  final $Res Function(_MediaMeta) _then;

  /// Create a copy of MediaMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = freezed,
    Object? page = freezed,
    Object? size = freezed,
  }) {
    return _then(_MediaMeta(
      total: freezed == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
