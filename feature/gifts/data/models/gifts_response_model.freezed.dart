// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gifts_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GiftsResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  Meta? get meta;
  @JsonKey(name: "data")
  GiftsData? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of GiftsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiftsResponseModelCopyWith<GiftsResponseModel> get copyWith =>
      _$GiftsResponseModelCopyWithImpl<GiftsResponseModel>(
          this as GiftsResponseModel, _$identity);

  /// Serializes this GiftsResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiftsResponseModel &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, code, message, meta,
      data, const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'GiftsResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $GiftsResponseModelCopyWith<$Res> {
  factory $GiftsResponseModelCopyWith(
          GiftsResponseModel value, $Res Function(GiftsResponseModel) _then) =
      _$GiftsResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") GiftsData? data,
      @JsonKey(name: "errors") dynamic errors});

  $MetaCopyWith<$Res>? get meta;
  $GiftsDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$GiftsResponseModelCopyWithImpl<$Res>
    implements $GiftsResponseModelCopyWith<$Res> {
  _$GiftsResponseModelCopyWithImpl(this._self, this._then);

  final GiftsResponseModel _self;
  final $Res Function(GiftsResponseModel) _then;

  /// Create a copy of GiftsResponseModel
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
              as Meta?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as GiftsData?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of GiftsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $MetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of GiftsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiftsDataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $GiftsDataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GiftsResponseModel].
extension GiftsResponseModelPatterns on GiftsResponseModel {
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
    TResult Function(_GiftsResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftsResponseModel() when $default != null:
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
    TResult Function(_GiftsResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsResponseModel():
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
    TResult? Function(_GiftsResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsResponseModel() when $default != null:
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
            @JsonKey(name: "meta") Meta? meta,
            @JsonKey(name: "data") GiftsData? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftsResponseModel() when $default != null:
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
            @JsonKey(name: "meta") Meta? meta,
            @JsonKey(name: "data") GiftsData? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsResponseModel():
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
            @JsonKey(name: "meta") Meta? meta,
            @JsonKey(name: "data") GiftsData? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GiftsResponseModel implements GiftsResponseModel {
  const _GiftsResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") this.data,
      @JsonKey(name: "errors") this.errors});
  factory _GiftsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GiftsResponseModelFromJson(json);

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
  final Meta? meta;
  @override
  @JsonKey(name: "data")
  final GiftsData? data;
  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of GiftsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GiftsResponseModelCopyWith<_GiftsResponseModel> get copyWith =>
      __$GiftsResponseModelCopyWithImpl<_GiftsResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GiftsResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GiftsResponseModel &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.meta, meta) || other.meta == meta) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other.errors, errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, code, message, meta,
      data, const DeepCollectionEquality().hash(errors));

  @override
  String toString() {
    return 'GiftsResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$GiftsResponseModelCopyWith<$Res>
    implements $GiftsResponseModelCopyWith<$Res> {
  factory _$GiftsResponseModelCopyWith(
          _GiftsResponseModel value, $Res Function(_GiftsResponseModel) _then) =
      __$GiftsResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") GiftsData? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $MetaCopyWith<$Res>? get meta;
  @override
  $GiftsDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$GiftsResponseModelCopyWithImpl<$Res>
    implements _$GiftsResponseModelCopyWith<$Res> {
  __$GiftsResponseModelCopyWithImpl(this._self, this._then);

  final _GiftsResponseModel _self;
  final $Res Function(_GiftsResponseModel) _then;

  /// Create a copy of GiftsResponseModel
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
    return _then(_GiftsResponseModel(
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
              as Meta?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as GiftsData?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of GiftsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $MetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }

  /// Create a copy of GiftsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiftsDataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $GiftsDataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
mixin _$GiftsData {
  @JsonKey(name: "list")
  List<GiftItem>? get list;
  @JsonKey(name: "totals")
  GiftsTotals? get totals;

  /// Create a copy of GiftsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiftsDataCopyWith<GiftsData> get copyWith =>
      _$GiftsDataCopyWithImpl<GiftsData>(this as GiftsData, _$identity);

  /// Serializes this GiftsData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiftsData &&
            const DeepCollectionEquality().equals(other.list, list) &&
            (identical(other.totals, totals) || other.totals == totals));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(list), totals);

  @override
  String toString() {
    return 'GiftsData(list: $list, totals: $totals)';
  }
}

/// @nodoc
abstract mixin class $GiftsDataCopyWith<$Res> {
  factory $GiftsDataCopyWith(GiftsData value, $Res Function(GiftsData) _then) =
      _$GiftsDataCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "list") List<GiftItem>? list,
      @JsonKey(name: "totals") GiftsTotals? totals});

  $GiftsTotalsCopyWith<$Res>? get totals;
}

/// @nodoc
class _$GiftsDataCopyWithImpl<$Res> implements $GiftsDataCopyWith<$Res> {
  _$GiftsDataCopyWithImpl(this._self, this._then);

  final GiftsData _self;
  final $Res Function(GiftsData) _then;

  /// Create a copy of GiftsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? totals = freezed,
  }) {
    return _then(_self.copyWith(
      list: freezed == list
          ? _self.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<GiftItem>?,
      totals: freezed == totals
          ? _self.totals
          : totals // ignore: cast_nullable_to_non_nullable
              as GiftsTotals?,
    ));
  }

  /// Create a copy of GiftsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiftsTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
      return null;
    }

    return $GiftsTotalsCopyWith<$Res>(_self.totals!, (value) {
      return _then(_self.copyWith(totals: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GiftsData].
extension GiftsDataPatterns on GiftsData {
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
    TResult Function(_GiftsData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftsData() when $default != null:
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
    TResult Function(_GiftsData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsData():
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
    TResult? Function(_GiftsData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsData() when $default != null:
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
    TResult Function(@JsonKey(name: "list") List<GiftItem>? list,
            @JsonKey(name: "totals") GiftsTotals? totals)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftsData() when $default != null:
        return $default(_that.list, _that.totals);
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
    TResult Function(@JsonKey(name: "list") List<GiftItem>? list,
            @JsonKey(name: "totals") GiftsTotals? totals)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsData():
        return $default(_that.list, _that.totals);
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
    TResult? Function(@JsonKey(name: "list") List<GiftItem>? list,
            @JsonKey(name: "totals") GiftsTotals? totals)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsData() when $default != null:
        return $default(_that.list, _that.totals);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GiftsData implements GiftsData {
  const _GiftsData(
      {@JsonKey(name: "list") final List<GiftItem>? list,
      @JsonKey(name: "totals") this.totals})
      : _list = list;
  factory _GiftsData.fromJson(Map<String, dynamic> json) =>
      _$GiftsDataFromJson(json);

  final List<GiftItem>? _list;
  @override
  @JsonKey(name: "list")
  List<GiftItem>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "totals")
  final GiftsTotals? totals;

  /// Create a copy of GiftsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GiftsDataCopyWith<_GiftsData> get copyWith =>
      __$GiftsDataCopyWithImpl<_GiftsData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GiftsDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GiftsData &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.totals, totals) || other.totals == totals));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), totals);

  @override
  String toString() {
    return 'GiftsData(list: $list, totals: $totals)';
  }
}

/// @nodoc
abstract mixin class _$GiftsDataCopyWith<$Res>
    implements $GiftsDataCopyWith<$Res> {
  factory _$GiftsDataCopyWith(
          _GiftsData value, $Res Function(_GiftsData) _then) =
      __$GiftsDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "list") List<GiftItem>? list,
      @JsonKey(name: "totals") GiftsTotals? totals});

  @override
  $GiftsTotalsCopyWith<$Res>? get totals;
}

/// @nodoc
class __$GiftsDataCopyWithImpl<$Res> implements _$GiftsDataCopyWith<$Res> {
  __$GiftsDataCopyWithImpl(this._self, this._then);

  final _GiftsData _self;
  final $Res Function(_GiftsData) _then;

  /// Create a copy of GiftsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? list = freezed,
    Object? totals = freezed,
  }) {
    return _then(_GiftsData(
      list: freezed == list
          ? _self._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<GiftItem>?,
      totals: freezed == totals
          ? _self.totals
          : totals // ignore: cast_nullable_to_non_nullable
              as GiftsTotals?,
    ));
  }

  /// Create a copy of GiftsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiftsTotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
      return null;
    }

    return $GiftsTotalsCopyWith<$Res>(_self.totals!, (value) {
      return _then(_self.copyWith(totals: value));
    });
  }
}

/// @nodoc
mixin _$GiftItem {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "amount")
  int? get amount;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "transactionId")
  String? get transactionId;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "withdrawStatus")
  String? get withdrawStatus;
  @JsonKey(name: "withdrawnAt")
  DateTime? get withdrawnAt;
  @JsonKey(name: "sender")
  Sender? get sender;
  @JsonKey(name: "event")
  Event? get event;

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiftItemCopyWith<GiftItem> get copyWith =>
      _$GiftItemCopyWithImpl<GiftItem>(this as GiftItem, _$identity);

  /// Serializes this GiftItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiftItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.withdrawStatus, withdrawStatus) ||
                other.withdrawStatus == withdrawStatus) &&
            (identical(other.withdrawnAt, withdrawnAt) ||
                other.withdrawnAt == withdrawnAt) &&
            (identical(other.sender, sender) || other.sender == sender) &&
            (identical(other.event, event) || other.event == event));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, amount, message,
      transactionId, createdAt, withdrawStatus, withdrawnAt, sender, event);

  @override
  String toString() {
    return 'GiftItem(id: $id, amount: $amount, message: $message, transactionId: $transactionId, createdAt: $createdAt, withdrawStatus: $withdrawStatus, withdrawnAt: $withdrawnAt, sender: $sender, event: $event)';
  }
}

/// @nodoc
abstract mixin class $GiftItemCopyWith<$Res> {
  factory $GiftItemCopyWith(GiftItem value, $Res Function(GiftItem) _then) =
      _$GiftItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "amount") int? amount,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "transactionId") String? transactionId,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "withdrawStatus") String? withdrawStatus,
      @JsonKey(name: "withdrawnAt") DateTime? withdrawnAt,
      @JsonKey(name: "sender") Sender? sender,
      @JsonKey(name: "event") Event? event});

  $SenderCopyWith<$Res>? get sender;
  $EventCopyWith<$Res>? get event;
}

/// @nodoc
class _$GiftItemCopyWithImpl<$Res> implements $GiftItemCopyWith<$Res> {
  _$GiftItemCopyWithImpl(this._self, this._then);

  final GiftItem _self;
  final $Res Function(GiftItem) _then;

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? amount = freezed,
    Object? message = freezed,
    Object? transactionId = freezed,
    Object? createdAt = freezed,
    Object? withdrawStatus = freezed,
    Object? withdrawnAt = freezed,
    Object? sender = freezed,
    Object? event = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      withdrawStatus: freezed == withdrawStatus
          ? _self.withdrawStatus
          : withdrawStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      withdrawnAt: freezed == withdrawnAt
          ? _self.withdrawnAt
          : withdrawnAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      sender: freezed == sender
          ? _self.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as Sender?,
      event: freezed == event
          ? _self.event
          : event // ignore: cast_nullable_to_non_nullable
              as Event?,
    ));
  }

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SenderCopyWith<$Res>? get sender {
    if (_self.sender == null) {
      return null;
    }

    return $SenderCopyWith<$Res>(_self.sender!, (value) {
      return _then(_self.copyWith(sender: value));
    });
  }

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventCopyWith<$Res>? get event {
    if (_self.event == null) {
      return null;
    }

    return $EventCopyWith<$Res>(_self.event!, (value) {
      return _then(_self.copyWith(event: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GiftItem].
extension GiftItemPatterns on GiftItem {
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
    TResult Function(_GiftItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftItem() when $default != null:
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
    TResult Function(_GiftItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftItem():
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
    TResult? Function(_GiftItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftItem() when $default != null:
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
            @JsonKey(name: "amount") int? amount,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "transactionId") String? transactionId,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "withdrawStatus") String? withdrawStatus,
            @JsonKey(name: "withdrawnAt") DateTime? withdrawnAt,
            @JsonKey(name: "sender") Sender? sender,
            @JsonKey(name: "event") Event? event)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftItem() when $default != null:
        return $default(
            _that.id,
            _that.amount,
            _that.message,
            _that.transactionId,
            _that.createdAt,
            _that.withdrawStatus,
            _that.withdrawnAt,
            _that.sender,
            _that.event);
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
            @JsonKey(name: "amount") int? amount,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "transactionId") String? transactionId,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "withdrawStatus") String? withdrawStatus,
            @JsonKey(name: "withdrawnAt") DateTime? withdrawnAt,
            @JsonKey(name: "sender") Sender? sender,
            @JsonKey(name: "event") Event? event)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftItem():
        return $default(
            _that.id,
            _that.amount,
            _that.message,
            _that.transactionId,
            _that.createdAt,
            _that.withdrawStatus,
            _that.withdrawnAt,
            _that.sender,
            _that.event);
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
            @JsonKey(name: "amount") int? amount,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "transactionId") String? transactionId,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "withdrawStatus") String? withdrawStatus,
            @JsonKey(name: "withdrawnAt") DateTime? withdrawnAt,
            @JsonKey(name: "sender") Sender? sender,
            @JsonKey(name: "event") Event? event)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftItem() when $default != null:
        return $default(
            _that.id,
            _that.amount,
            _that.message,
            _that.transactionId,
            _that.createdAt,
            _that.withdrawStatus,
            _that.withdrawnAt,
            _that.sender,
            _that.event);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GiftItem implements GiftItem {
  const _GiftItem(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "amount") this.amount,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "transactionId") this.transactionId,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "withdrawStatus") this.withdrawStatus,
      @JsonKey(name: "withdrawnAt") this.withdrawnAt,
      @JsonKey(name: "sender") this.sender,
      @JsonKey(name: "event") this.event});
  factory _GiftItem.fromJson(Map<String, dynamic> json) =>
      _$GiftItemFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "amount")
  final int? amount;
  @override
  @JsonKey(name: "message")
  final String? message;
  @override
  @JsonKey(name: "transactionId")
  final String? transactionId;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "withdrawStatus")
  final String? withdrawStatus;
  @override
  @JsonKey(name: "withdrawnAt")
  final DateTime? withdrawnAt;
  @override
  @JsonKey(name: "sender")
  final Sender? sender;
  @override
  @JsonKey(name: "event")
  final Event? event;

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GiftItemCopyWith<_GiftItem> get copyWith =>
      __$GiftItemCopyWithImpl<_GiftItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GiftItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GiftItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.withdrawStatus, withdrawStatus) ||
                other.withdrawStatus == withdrawStatus) &&
            (identical(other.withdrawnAt, withdrawnAt) ||
                other.withdrawnAt == withdrawnAt) &&
            (identical(other.sender, sender) || other.sender == sender) &&
            (identical(other.event, event) || other.event == event));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, amount, message,
      transactionId, createdAt, withdrawStatus, withdrawnAt, sender, event);

  @override
  String toString() {
    return 'GiftItem(id: $id, amount: $amount, message: $message, transactionId: $transactionId, createdAt: $createdAt, withdrawStatus: $withdrawStatus, withdrawnAt: $withdrawnAt, sender: $sender, event: $event)';
  }
}

/// @nodoc
abstract mixin class _$GiftItemCopyWith<$Res>
    implements $GiftItemCopyWith<$Res> {
  factory _$GiftItemCopyWith(_GiftItem value, $Res Function(_GiftItem) _then) =
      __$GiftItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "amount") int? amount,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "transactionId") String? transactionId,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "withdrawStatus") String? withdrawStatus,
      @JsonKey(name: "withdrawnAt") DateTime? withdrawnAt,
      @JsonKey(name: "sender") Sender? sender,
      @JsonKey(name: "event") Event? event});

  @override
  $SenderCopyWith<$Res>? get sender;
  @override
  $EventCopyWith<$Res>? get event;
}

/// @nodoc
class __$GiftItemCopyWithImpl<$Res> implements _$GiftItemCopyWith<$Res> {
  __$GiftItemCopyWithImpl(this._self, this._then);

  final _GiftItem _self;
  final $Res Function(_GiftItem) _then;

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? amount = freezed,
    Object? message = freezed,
    Object? transactionId = freezed,
    Object? createdAt = freezed,
    Object? withdrawStatus = freezed,
    Object? withdrawnAt = freezed,
    Object? sender = freezed,
    Object? event = freezed,
  }) {
    return _then(_GiftItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      withdrawStatus: freezed == withdrawStatus
          ? _self.withdrawStatus
          : withdrawStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      withdrawnAt: freezed == withdrawnAt
          ? _self.withdrawnAt
          : withdrawnAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      sender: freezed == sender
          ? _self.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as Sender?,
      event: freezed == event
          ? _self.event
          : event // ignore: cast_nullable_to_non_nullable
              as Event?,
    ));
  }

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SenderCopyWith<$Res>? get sender {
    if (_self.sender == null) {
      return null;
    }

    return $SenderCopyWith<$Res>(_self.sender!, (value) {
      return _then(_self.copyWith(sender: value));
    });
  }

  /// Create a copy of GiftItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventCopyWith<$Res>? get event {
    if (_self.event == null) {
      return null;
    }

    return $EventCopyWith<$Res>(_self.event!, (value) {
      return _then(_self.copyWith(event: value));
    });
  }
}

/// @nodoc
mixin _$Sender {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "name")
  String? get name;
  @JsonKey(name: "icon")
  String? get icon;

  /// Create a copy of Sender
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SenderCopyWith<Sender> get copyWith =>
      _$SenderCopyWithImpl<Sender>(this as Sender, _$identity);

  /// Serializes this Sender to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Sender &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, icon);

  @override
  String toString() {
    return 'Sender(id: $id, name: $name, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class $SenderCopyWith<$Res> {
  factory $SenderCopyWith(Sender value, $Res Function(Sender) _then) =
      _$SenderCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "icon") String? icon});
}

/// @nodoc
class _$SenderCopyWithImpl<$Res> implements $SenderCopyWith<$Res> {
  _$SenderCopyWithImpl(this._self, this._then);

  final Sender _self;
  final $Res Function(Sender) _then;

  /// Create a copy of Sender
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? icon = freezed,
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
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Sender].
extension SenderPatterns on Sender {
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
    TResult Function(_Sender value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Sender() when $default != null:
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
    TResult Function(_Sender value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Sender():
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
    TResult? Function(_Sender value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Sender() when $default != null:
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
            @JsonKey(name: "icon") String? icon)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Sender() when $default != null:
        return $default(_that.id, _that.name, _that.icon);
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
            @JsonKey(name: "icon") String? icon)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Sender():
        return $default(_that.id, _that.name, _that.icon);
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
            @JsonKey(name: "icon") String? icon)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Sender() when $default != null:
        return $default(_that.id, _that.name, _that.icon);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Sender implements Sender {
  const _Sender(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "name") this.name,
      @JsonKey(name: "icon") this.icon});
  factory _Sender.fromJson(Map<String, dynamic> json) => _$SenderFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "name")
  final String? name;
  @override
  @JsonKey(name: "icon")
  final String? icon;

  /// Create a copy of Sender
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SenderCopyWith<_Sender> get copyWith =>
      __$SenderCopyWithImpl<_Sender>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SenderToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Sender &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, icon);

  @override
  String toString() {
    return 'Sender(id: $id, name: $name, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class _$SenderCopyWith<$Res> implements $SenderCopyWith<$Res> {
  factory _$SenderCopyWith(_Sender value, $Res Function(_Sender) _then) =
      __$SenderCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "icon") String? icon});
}

/// @nodoc
class __$SenderCopyWithImpl<$Res> implements _$SenderCopyWith<$Res> {
  __$SenderCopyWithImpl(this._self, this._then);

  final _Sender _self;
  final $Res Function(_Sender) _then;

  /// Create a copy of Sender
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? icon = freezed,
  }) {
    return _then(_Sender(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Event {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "name")
  String? get name;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventCopyWith<Event> get copyWith =>
      _$EventCopyWithImpl<Event>(this as Event, _$identity);

  /// Serializes this Event to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Event &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  String toString() {
    return 'Event(id: $id, name: $name)';
  }
}

/// @nodoc
abstract mixin class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) _then) =
      _$EventCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id, @JsonKey(name: "name") String? name});
}

/// @nodoc
class _$EventCopyWithImpl<$Res> implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._self, this._then);

  final Event _self;
  final $Res Function(Event) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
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
    ));
  }
}

/// Adds pattern-matching-related methods to [Event].
extension EventPatterns on Event {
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
    TResult Function(_Event value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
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
    TResult Function(_Event value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event():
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
    TResult? Function(_Event value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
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
    TResult Function(@JsonKey(name: "id") String? id,
            @JsonKey(name: "name") String? name)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
        return $default(_that.id, _that.name);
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
    TResult Function(@JsonKey(name: "id") String? id,
            @JsonKey(name: "name") String? name)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event():
        return $default(_that.id, _that.name);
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
    TResult? Function(@JsonKey(name: "id") String? id,
            @JsonKey(name: "name") String? name)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
        return $default(_that.id, _that.name);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Event implements Event {
  const _Event(
      {@JsonKey(name: "id") this.id, @JsonKey(name: "name") this.name});
  factory _Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "name")
  final String? name;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventCopyWith<_Event> get copyWith =>
      __$EventCopyWithImpl<_Event>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Event &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  String toString() {
    return 'Event(id: $id, name: $name)';
  }
}

/// @nodoc
abstract mixin class _$EventCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$EventCopyWith(_Event value, $Res Function(_Event) _then) =
      __$EventCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id, @JsonKey(name: "name") String? name});
}

/// @nodoc
class __$EventCopyWithImpl<$Res> implements _$EventCopyWith<$Res> {
  __$EventCopyWithImpl(this._self, this._then);

  final _Event _self;
  final $Res Function(_Event) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_Event(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$GiftsTotals {
  @JsonKey(name: "totalCount")
  int? get totalCount;
  @JsonKey(name: "totalAmount")
  int? get totalAmount;
  @JsonKey(name: "totalWithdrawn")
  int? get totalWithdrawn;
  @JsonKey(name: "totalPending")
  int? get totalPending;

  /// Create a copy of GiftsTotals
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiftsTotalsCopyWith<GiftsTotals> get copyWith =>
      _$GiftsTotalsCopyWithImpl<GiftsTotals>(this as GiftsTotals, _$identity);

  /// Serializes this GiftsTotals to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiftsTotals &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.totalWithdrawn, totalWithdrawn) ||
                other.totalWithdrawn == totalWithdrawn) &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, totalCount, totalAmount, totalWithdrawn, totalPending);

  @override
  String toString() {
    return 'GiftsTotals(totalCount: $totalCount, totalAmount: $totalAmount, totalWithdrawn: $totalWithdrawn, totalPending: $totalPending)';
  }
}

/// @nodoc
abstract mixin class $GiftsTotalsCopyWith<$Res> {
  factory $GiftsTotalsCopyWith(
          GiftsTotals value, $Res Function(GiftsTotals) _then) =
      _$GiftsTotalsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "totalCount") int? totalCount,
      @JsonKey(name: "totalAmount") int? totalAmount,
      @JsonKey(name: "totalWithdrawn") int? totalWithdrawn,
      @JsonKey(name: "totalPending") int? totalPending});
}

/// @nodoc
class _$GiftsTotalsCopyWithImpl<$Res> implements $GiftsTotalsCopyWith<$Res> {
  _$GiftsTotalsCopyWithImpl(this._self, this._then);

  final GiftsTotals _self;
  final $Res Function(GiftsTotals) _then;

  /// Create a copy of GiftsTotals
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCount = freezed,
    Object? totalAmount = freezed,
    Object? totalWithdrawn = freezed,
    Object? totalPending = freezed,
  }) {
    return _then(_self.copyWith(
      totalCount: freezed == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalAmount: freezed == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalWithdrawn: freezed == totalWithdrawn
          ? _self.totalWithdrawn
          : totalWithdrawn // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPending: freezed == totalPending
          ? _self.totalPending
          : totalPending // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GiftsTotals].
extension GiftsTotalsPatterns on GiftsTotals {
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
    TResult Function(_GiftsTotals value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftsTotals() when $default != null:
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
    TResult Function(_GiftsTotals value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsTotals():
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
    TResult? Function(_GiftsTotals value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsTotals() when $default != null:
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
            @JsonKey(name: "totalCount") int? totalCount,
            @JsonKey(name: "totalAmount") int? totalAmount,
            @JsonKey(name: "totalWithdrawn") int? totalWithdrawn,
            @JsonKey(name: "totalPending") int? totalPending)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftsTotals() when $default != null:
        return $default(_that.totalCount, _that.totalAmount,
            _that.totalWithdrawn, _that.totalPending);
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
            @JsonKey(name: "totalCount") int? totalCount,
            @JsonKey(name: "totalAmount") int? totalAmount,
            @JsonKey(name: "totalWithdrawn") int? totalWithdrawn,
            @JsonKey(name: "totalPending") int? totalPending)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsTotals():
        return $default(_that.totalCount, _that.totalAmount,
            _that.totalWithdrawn, _that.totalPending);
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
            @JsonKey(name: "totalCount") int? totalCount,
            @JsonKey(name: "totalAmount") int? totalAmount,
            @JsonKey(name: "totalWithdrawn") int? totalWithdrawn,
            @JsonKey(name: "totalPending") int? totalPending)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftsTotals() when $default != null:
        return $default(_that.totalCount, _that.totalAmount,
            _that.totalWithdrawn, _that.totalPending);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GiftsTotals implements GiftsTotals {
  const _GiftsTotals(
      {@JsonKey(name: "totalCount") this.totalCount,
      @JsonKey(name: "totalAmount") this.totalAmount,
      @JsonKey(name: "totalWithdrawn") this.totalWithdrawn,
      @JsonKey(name: "totalPending") this.totalPending});
  factory _GiftsTotals.fromJson(Map<String, dynamic> json) =>
      _$GiftsTotalsFromJson(json);

  @override
  @JsonKey(name: "totalCount")
  final int? totalCount;
  @override
  @JsonKey(name: "totalAmount")
  final int? totalAmount;
  @override
  @JsonKey(name: "totalWithdrawn")
  final int? totalWithdrawn;
  @override
  @JsonKey(name: "totalPending")
  final int? totalPending;

  /// Create a copy of GiftsTotals
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GiftsTotalsCopyWith<_GiftsTotals> get copyWith =>
      __$GiftsTotalsCopyWithImpl<_GiftsTotals>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GiftsTotalsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GiftsTotals &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.totalWithdrawn, totalWithdrawn) ||
                other.totalWithdrawn == totalWithdrawn) &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, totalCount, totalAmount, totalWithdrawn, totalPending);

  @override
  String toString() {
    return 'GiftsTotals(totalCount: $totalCount, totalAmount: $totalAmount, totalWithdrawn: $totalWithdrawn, totalPending: $totalPending)';
  }
}

/// @nodoc
abstract mixin class _$GiftsTotalsCopyWith<$Res>
    implements $GiftsTotalsCopyWith<$Res> {
  factory _$GiftsTotalsCopyWith(
          _GiftsTotals value, $Res Function(_GiftsTotals) _then) =
      __$GiftsTotalsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "totalCount") int? totalCount,
      @JsonKey(name: "totalAmount") int? totalAmount,
      @JsonKey(name: "totalWithdrawn") int? totalWithdrawn,
      @JsonKey(name: "totalPending") int? totalPending});
}

/// @nodoc
class __$GiftsTotalsCopyWithImpl<$Res> implements _$GiftsTotalsCopyWith<$Res> {
  __$GiftsTotalsCopyWithImpl(this._self, this._then);

  final _GiftsTotals _self;
  final $Res Function(_GiftsTotals) _then;

  /// Create a copy of GiftsTotals
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalCount = freezed,
    Object? totalAmount = freezed,
    Object? totalWithdrawn = freezed,
    Object? totalPending = freezed,
  }) {
    return _then(_GiftsTotals(
      totalCount: freezed == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalAmount: freezed == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalWithdrawn: freezed == totalWithdrawn
          ? _self.totalWithdrawn
          : totalWithdrawn // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPending: freezed == totalPending
          ? _self.totalPending
          : totalPending // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
mixin _$Meta {
  @JsonKey(name: "total")
  int? get total;
  @JsonKey(name: "page")
  int? get page;
  @JsonKey(name: "size")
  int? get size;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MetaCopyWith<Meta> get copyWith =>
      _$MetaCopyWithImpl<Meta>(this as Meta, _$identity);

  /// Serializes this Meta to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Meta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'Meta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class $MetaCopyWith<$Res> {
  factory $MetaCopyWith(Meta value, $Res Function(Meta) _then) =
      _$MetaCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class _$MetaCopyWithImpl<$Res> implements $MetaCopyWith<$Res> {
  _$MetaCopyWithImpl(this._self, this._then);

  final Meta _self;
  final $Res Function(Meta) _then;

  /// Create a copy of Meta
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

/// Adds pattern-matching-related methods to [Meta].
extension MetaPatterns on Meta {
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
    TResult Function(_Meta value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Meta() when $default != null:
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
    TResult Function(_Meta value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Meta():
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
    TResult? Function(_Meta value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Meta() when $default != null:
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
      case _Meta() when $default != null:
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
      case _Meta():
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
      case _Meta() when $default != null:
        return $default(_that.total, _that.page, _that.size);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Meta implements Meta {
  const _Meta(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "page") this.page,
      @JsonKey(name: "size") this.size});
  factory _Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "page")
  final int? page;
  @override
  @JsonKey(name: "size")
  final int? size;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MetaCopyWith<_Meta> get copyWith =>
      __$MetaCopyWithImpl<_Meta>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MetaToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Meta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'Meta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class _$MetaCopyWith<$Res> implements $MetaCopyWith<$Res> {
  factory _$MetaCopyWith(_Meta value, $Res Function(_Meta) _then) =
      __$MetaCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class __$MetaCopyWithImpl<$Res> implements _$MetaCopyWith<$Res> {
  __$MetaCopyWithImpl(this._self, this._then);

  final _Meta _self;
  final $Res Function(_Meta) _then;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = freezed,
    Object? page = freezed,
    Object? size = freezed,
  }) {
    return _then(_Meta(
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
