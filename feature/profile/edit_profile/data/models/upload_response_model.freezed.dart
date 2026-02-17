// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "data")
  UploadData? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of UploadResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadResponseModelCopyWith<UploadResponseModel> get copyWith =>
      _$UploadResponseModelCopyWithImpl<UploadResponseModel>(
          this as UploadResponseModel, _$identity);

  /// Serializes this UploadResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadResponseModel &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, code, message, data,
      const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'UploadResponseModel(success: $success, code: $code, message: $message, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $UploadResponseModelCopyWith<$Res> {
  factory $UploadResponseModelCopyWith(
          UploadResponseModel value, $Res Function(UploadResponseModel) _then) =
      _$UploadResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "data") UploadData? data,
      @JsonKey(name: "errors") dynamic errors});

  $UploadDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$UploadResponseModelCopyWithImpl<$Res>
    implements $UploadResponseModelCopyWith<$Res> {
  _$UploadResponseModelCopyWithImpl(this._self, this._then);

  final UploadResponseModel _self;
  final $Res Function(UploadResponseModel) _then;

  /// Create a copy of UploadResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? code = freezed,
    Object? message = freezed,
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as UploadData?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of UploadResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UploadDataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $UploadDataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UploadResponseModel].
extension UploadResponseModelPatterns on UploadResponseModel {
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
    TResult Function(_UploadResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UploadResponseModel() when $default != null:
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
    TResult Function(_UploadResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadResponseModel():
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
    TResult? Function(_UploadResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadResponseModel() when $default != null:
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
            @JsonKey(name: "data") UploadData? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UploadResponseModel() when $default != null:
        return $default(
            _that.success, _that.code, _that.message, _that.data, _that.errors);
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
            @JsonKey(name: "data") UploadData? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadResponseModel():
        return $default(
            _that.success, _that.code, _that.message, _that.data, _that.errors);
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
            @JsonKey(name: "data") UploadData? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadResponseModel() when $default != null:
        return $default(
            _that.success, _that.code, _that.message, _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UploadResponseModel implements UploadResponseModel {
  const _UploadResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "data") this.data,
      @JsonKey(name: "errors") this.errors});
  factory _UploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UploadResponseModelFromJson(json);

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
  @JsonKey(name: "data")
  final UploadData? data;
  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of UploadResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UploadResponseModelCopyWith<_UploadResponseModel> get copyWith =>
      __$UploadResponseModelCopyWithImpl<_UploadResponseModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UploadResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UploadResponseModel &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, code, message, data,
      const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'UploadResponseModel(success: $success, code: $code, message: $message, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$UploadResponseModelCopyWith<$Res>
    implements $UploadResponseModelCopyWith<$Res> {
  factory _$UploadResponseModelCopyWith(_UploadResponseModel value,
          $Res Function(_UploadResponseModel) _then) =
      __$UploadResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "data") UploadData? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $UploadDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$UploadResponseModelCopyWithImpl<$Res>
    implements _$UploadResponseModelCopyWith<$Res> {
  __$UploadResponseModelCopyWithImpl(this._self, this._then);

  final _UploadResponseModel _self;
  final $Res Function(_UploadResponseModel) _then;

  /// Create a copy of UploadResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? success = freezed,
    Object? code = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? errors = freezed,
  }) {
    return _then(_UploadResponseModel(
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as UploadData?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of UploadResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UploadDataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $UploadDataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
mixin _$UploadData {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "path")
  String? get path;
  @JsonKey(name: "url")
  String? get url;
  @JsonKey(name: "type")
  String? get type;
  @JsonKey(name: "size")
  int? get size;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;

  /// Create a copy of UploadData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadDataCopyWith<UploadData> get copyWith =>
      _$UploadDataCopyWithImpl<UploadData>(this as UploadData, _$identity);

  /// Serializes this UploadData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadData &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, path, url, type, size, createdAt);

  @override
  String toString() {
    return 'UploadData(id: $id, path: $path, url: $url, type: $type, size: $size, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $UploadDataCopyWith<$Res> {
  factory $UploadDataCopyWith(
          UploadData value, $Res Function(UploadData) _then) =
      _$UploadDataCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "path") String? path,
      @JsonKey(name: "url") String? url,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "size") int? size,
      @JsonKey(name: "createdAt") DateTime? createdAt});
}

/// @nodoc
class _$UploadDataCopyWithImpl<$Res> implements $UploadDataCopyWith<$Res> {
  _$UploadDataCopyWithImpl(this._self, this._then);

  final UploadData _self;
  final $Res Function(UploadData) _then;

  /// Create a copy of UploadData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? path = freezed,
    Object? url = freezed,
    Object? type = freezed,
    Object? size = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      path: freezed == path
          ? _self.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [UploadData].
extension UploadDataPatterns on UploadData {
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
    TResult Function(_UploadData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UploadData() when $default != null:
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
    TResult Function(_UploadData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadData():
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
    TResult? Function(_UploadData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadData() when $default != null:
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
            @JsonKey(name: "path") String? path,
            @JsonKey(name: "url") String? url,
            @JsonKey(name: "type") String? type,
            @JsonKey(name: "size") int? size,
            @JsonKey(name: "createdAt") DateTime? createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UploadData() when $default != null:
        return $default(_that.id, _that.path, _that.url, _that.type, _that.size,
            _that.createdAt);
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
            @JsonKey(name: "path") String? path,
            @JsonKey(name: "url") String? url,
            @JsonKey(name: "type") String? type,
            @JsonKey(name: "size") int? size,
            @JsonKey(name: "createdAt") DateTime? createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadData():
        return $default(_that.id, _that.path, _that.url, _that.type, _that.size,
            _that.createdAt);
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
            @JsonKey(name: "path") String? path,
            @JsonKey(name: "url") String? url,
            @JsonKey(name: "type") String? type,
            @JsonKey(name: "size") int? size,
            @JsonKey(name: "createdAt") DateTime? createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadData() when $default != null:
        return $default(_that.id, _that.path, _that.url, _that.type, _that.size,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UploadData implements UploadData {
  const _UploadData(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "path") this.path,
      @JsonKey(name: "url") this.url,
      @JsonKey(name: "type") this.type,
      @JsonKey(name: "size") this.size,
      @JsonKey(name: "createdAt") this.createdAt});
  factory _UploadData.fromJson(Map<String, dynamic> json) =>
      _$UploadDataFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "path")
  final String? path;
  @override
  @JsonKey(name: "url")
  final String? url;
  @override
  @JsonKey(name: "type")
  final String? type;
  @override
  @JsonKey(name: "size")
  final int? size;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;

  /// Create a copy of UploadData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UploadDataCopyWith<_UploadData> get copyWith =>
      __$UploadDataCopyWithImpl<_UploadData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UploadDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UploadData &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, path, url, type, size, createdAt);

  @override
  String toString() {
    return 'UploadData(id: $id, path: $path, url: $url, type: $type, size: $size, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$UploadDataCopyWith<$Res>
    implements $UploadDataCopyWith<$Res> {
  factory _$UploadDataCopyWith(
          _UploadData value, $Res Function(_UploadData) _then) =
      __$UploadDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "path") String? path,
      @JsonKey(name: "url") String? url,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "size") int? size,
      @JsonKey(name: "createdAt") DateTime? createdAt});
}

/// @nodoc
class __$UploadDataCopyWithImpl<$Res> implements _$UploadDataCopyWith<$Res> {
  __$UploadDataCopyWithImpl(this._self, this._then);

  final _UploadData _self;
  final $Res Function(_UploadData) _then;

  /// Create a copy of UploadData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? path = freezed,
    Object? url = freezed,
    Object? type = freezed,
    Object? size = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_UploadData(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      path: freezed == path
          ? _self.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
