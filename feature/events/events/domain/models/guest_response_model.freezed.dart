// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guest_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuestResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  GuestMeta? get meta;
  @JsonKey(name: "data")
  List<GuestItem>? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of GuestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GuestResponseModelCopyWith<GuestResponseModel> get copyWith =>
      _$GuestResponseModelCopyWithImpl<GuestResponseModel>(
          this as GuestResponseModel, _$identity);

  /// Serializes this GuestResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GuestResponseModel &&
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
    return 'GuestResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $GuestResponseModelCopyWith<$Res> {
  factory $GuestResponseModelCopyWith(
          GuestResponseModel value, $Res Function(GuestResponseModel) _then) =
      _$GuestResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") GuestMeta? meta,
      @JsonKey(name: "data") List<GuestItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  $GuestMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class _$GuestResponseModelCopyWithImpl<$Res>
    implements $GuestResponseModelCopyWith<$Res> {
  _$GuestResponseModelCopyWithImpl(this._self, this._then);

  final GuestResponseModel _self;
  final $Res Function(GuestResponseModel) _then;

  /// Create a copy of GuestResponseModel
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
              as GuestMeta?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<GuestItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of GuestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GuestMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $GuestMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GuestResponseModel].
extension GuestResponseModelPatterns on GuestResponseModel {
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
    TResult Function(_GuestResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GuestResponseModel() when $default != null:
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
    TResult Function(_GuestResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestResponseModel():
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
    TResult? Function(_GuestResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestResponseModel() when $default != null:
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
            @JsonKey(name: "meta") GuestMeta? meta,
            @JsonKey(name: "data") List<GuestItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GuestResponseModel() when $default != null:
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
            @JsonKey(name: "meta") GuestMeta? meta,
            @JsonKey(name: "data") List<GuestItem>? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestResponseModel():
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
            @JsonKey(name: "meta") GuestMeta? meta,
            @JsonKey(name: "data") List<GuestItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GuestResponseModel implements GuestResponseModel {
  const _GuestResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") final List<GuestItem>? data,
      @JsonKey(name: "errors") this.errors})
      : _data = data;
  factory _GuestResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GuestResponseModelFromJson(json);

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
  final GuestMeta? meta;
  final List<GuestItem>? _data;
  @override
  @JsonKey(name: "data")
  List<GuestItem>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of GuestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GuestResponseModelCopyWith<_GuestResponseModel> get copyWith =>
      __$GuestResponseModelCopyWithImpl<_GuestResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GuestResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GuestResponseModel &&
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
    return 'GuestResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$GuestResponseModelCopyWith<$Res>
    implements $GuestResponseModelCopyWith<$Res> {
  factory _$GuestResponseModelCopyWith(
          _GuestResponseModel value, $Res Function(_GuestResponseModel) _then) =
      __$GuestResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") GuestMeta? meta,
      @JsonKey(name: "data") List<GuestItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $GuestMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class __$GuestResponseModelCopyWithImpl<$Res>
    implements _$GuestResponseModelCopyWith<$Res> {
  __$GuestResponseModelCopyWithImpl(this._self, this._then);

  final _GuestResponseModel _self;
  final $Res Function(_GuestResponseModel) _then;

  /// Create a copy of GuestResponseModel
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
    return _then(_GuestResponseModel(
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
              as GuestMeta?,
      data: freezed == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<GuestItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of GuestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GuestMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $GuestMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$GuestItem {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "name")
  String? get name;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;

  /// Create a copy of GuestItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GuestItemCopyWith<GuestItem> get copyWith =>
      _$GuestItemCopyWithImpl<GuestItem>(this as GuestItem, _$identity);

  /// Serializes this GuestItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GuestItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, createdAt);

  @override
  String toString() {
    return 'GuestItem(id: $id, name: $name, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $GuestItemCopyWith<$Res> {
  factory $GuestItemCopyWith(GuestItem value, $Res Function(GuestItem) _then) =
      _$GuestItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "createdAt") DateTime? createdAt});
}

/// @nodoc
class _$GuestItemCopyWithImpl<$Res> implements $GuestItemCopyWith<$Res> {
  _$GuestItemCopyWithImpl(this._self, this._then);

  final GuestItem _self;
  final $Res Function(GuestItem) _then;

  /// Create a copy of GuestItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GuestItem].
extension GuestItemPatterns on GuestItem {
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
    TResult Function(_GuestItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GuestItem() when $default != null:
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
    TResult Function(_GuestItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestItem():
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
    TResult? Function(_GuestItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestItem() when $default != null:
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
            @JsonKey(name: "name") String? name,
            @JsonKey(name: "createdAt") DateTime? createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GuestItem() when $default != null:
        return $default(_that.id, _that.name, _that.createdAt);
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
            @JsonKey(name: "name") String? name,
            @JsonKey(name: "createdAt") DateTime? createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestItem():
        return $default(_that.id, _that.name, _that.createdAt);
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
            @JsonKey(name: "name") String? name,
            @JsonKey(name: "createdAt") DateTime? createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestItem() when $default != null:
        return $default(_that.id, _that.name, _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GuestItem implements GuestItem {
  const _GuestItem(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "name") this.name,
      @JsonKey(name: "createdAt") this.createdAt});
  factory _GuestItem.fromJson(Map<String, dynamic> json) =>
      _$GuestItemFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "name")
  final String? name;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;

  /// Create a copy of GuestItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GuestItemCopyWith<_GuestItem> get copyWith =>
      __$GuestItemCopyWithImpl<_GuestItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GuestItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GuestItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, createdAt);

  @override
  String toString() {
    return 'GuestItem(id: $id, name: $name, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$GuestItemCopyWith<$Res>
    implements $GuestItemCopyWith<$Res> {
  factory _$GuestItemCopyWith(
          _GuestItem value, $Res Function(_GuestItem) _then) =
      __$GuestItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "createdAt") DateTime? createdAt});
}

/// @nodoc
class __$GuestItemCopyWithImpl<$Res> implements _$GuestItemCopyWith<$Res> {
  __$GuestItemCopyWithImpl(this._self, this._then);

  final _GuestItem _self;
  final $Res Function(_GuestItem) _then;

  /// Create a copy of GuestItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_GuestItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
mixin _$GuestMeta {
  @JsonKey(name: "total")
  int? get total;
  @JsonKey(name: "page")
  int? get page;
  @JsonKey(name: "size")
  int? get size;

  /// Create a copy of GuestMeta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GuestMetaCopyWith<GuestMeta> get copyWith =>
      _$GuestMetaCopyWithImpl<GuestMeta>(this as GuestMeta, _$identity);

  /// Serializes this GuestMeta to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GuestMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'GuestMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class $GuestMetaCopyWith<$Res> {
  factory $GuestMetaCopyWith(GuestMeta value, $Res Function(GuestMeta) _then) =
      _$GuestMetaCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class _$GuestMetaCopyWithImpl<$Res> implements $GuestMetaCopyWith<$Res> {
  _$GuestMetaCopyWithImpl(this._self, this._then);

  final GuestMeta _self;
  final $Res Function(GuestMeta) _then;

  /// Create a copy of GuestMeta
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

/// Adds pattern-matching-related methods to [GuestMeta].
extension GuestMetaPatterns on GuestMeta {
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
    TResult Function(_GuestMeta value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GuestMeta() when $default != null:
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
    TResult Function(_GuestMeta value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestMeta():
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
    TResult? Function(_GuestMeta value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GuestMeta() when $default != null:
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
      case _GuestMeta() when $default != null:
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
      case _GuestMeta():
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
      case _GuestMeta() when $default != null:
        return $default(_that.total, _that.page, _that.size);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GuestMeta implements GuestMeta {
  const _GuestMeta(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "page") this.page,
      @JsonKey(name: "size") this.size});
  factory _GuestMeta.fromJson(Map<String, dynamic> json) =>
      _$GuestMetaFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "page")
  final int? page;
  @override
  @JsonKey(name: "size")
  final int? size;

  /// Create a copy of GuestMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GuestMetaCopyWith<_GuestMeta> get copyWith =>
      __$GuestMetaCopyWithImpl<_GuestMeta>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GuestMetaToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GuestMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'GuestMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class _$GuestMetaCopyWith<$Res>
    implements $GuestMetaCopyWith<$Res> {
  factory _$GuestMetaCopyWith(
          _GuestMeta value, $Res Function(_GuestMeta) _then) =
      __$GuestMetaCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class __$GuestMetaCopyWithImpl<$Res> implements _$GuestMetaCopyWith<$Res> {
  __$GuestMetaCopyWithImpl(this._self, this._then);

  final _GuestMeta _self;
  final $Res Function(_GuestMeta) _then;

  /// Create a copy of GuestMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = freezed,
    Object? page = freezed,
    Object? size = freezed,
  }) {
    return _then(_GuestMeta(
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
