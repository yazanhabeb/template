// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'print_request_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrintRequestResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  PrintRequestMeta? get meta;
  @JsonKey(name: "data")
  List<PrintRequestItem>? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of PrintRequestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PrintRequestResponseModelCopyWith<PrintRequestResponseModel> get copyWith =>
      _$PrintRequestResponseModelCopyWithImpl<PrintRequestResponseModel>(
          this as PrintRequestResponseModel, _$identity);

  /// Serializes this PrintRequestResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrintRequestResponseModel &&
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
    return 'PrintRequestResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $PrintRequestResponseModelCopyWith<$Res> {
  factory $PrintRequestResponseModelCopyWith(PrintRequestResponseModel value,
          $Res Function(PrintRequestResponseModel) _then) =
      _$PrintRequestResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") PrintRequestMeta? meta,
      @JsonKey(name: "data") List<PrintRequestItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  $PrintRequestMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class _$PrintRequestResponseModelCopyWithImpl<$Res>
    implements $PrintRequestResponseModelCopyWith<$Res> {
  _$PrintRequestResponseModelCopyWithImpl(this._self, this._then);

  final PrintRequestResponseModel _self;
  final $Res Function(PrintRequestResponseModel) _then;

  /// Create a copy of PrintRequestResponseModel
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
              as PrintRequestMeta?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PrintRequestItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of PrintRequestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrintRequestMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $PrintRequestMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PrintRequestResponseModel].
extension PrintRequestResponseModelPatterns on PrintRequestResponseModel {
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
    TResult Function(_PrintRequestResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrintRequestResponseModel() when $default != null:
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
    TResult Function(_PrintRequestResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestResponseModel():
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
    TResult? Function(_PrintRequestResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestResponseModel() when $default != null:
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
            @JsonKey(name: "meta") PrintRequestMeta? meta,
            @JsonKey(name: "data") List<PrintRequestItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrintRequestResponseModel() when $default != null:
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
            @JsonKey(name: "meta") PrintRequestMeta? meta,
            @JsonKey(name: "data") List<PrintRequestItem>? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestResponseModel():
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
            @JsonKey(name: "meta") PrintRequestMeta? meta,
            @JsonKey(name: "data") List<PrintRequestItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PrintRequestResponseModel implements PrintRequestResponseModel {
  const _PrintRequestResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") final List<PrintRequestItem>? data,
      @JsonKey(name: "errors") this.errors})
      : _data = data;
  factory _PrintRequestResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PrintRequestResponseModelFromJson(json);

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
  final PrintRequestMeta? meta;
  final List<PrintRequestItem>? _data;
  @override
  @JsonKey(name: "data")
  List<PrintRequestItem>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of PrintRequestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PrintRequestResponseModelCopyWith<_PrintRequestResponseModel>
      get copyWith =>
          __$PrintRequestResponseModelCopyWithImpl<_PrintRequestResponseModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PrintRequestResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PrintRequestResponseModel &&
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
    return 'PrintRequestResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$PrintRequestResponseModelCopyWith<$Res>
    implements $PrintRequestResponseModelCopyWith<$Res> {
  factory _$PrintRequestResponseModelCopyWith(_PrintRequestResponseModel value,
          $Res Function(_PrintRequestResponseModel) _then) =
      __$PrintRequestResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") PrintRequestMeta? meta,
      @JsonKey(name: "data") List<PrintRequestItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $PrintRequestMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class __$PrintRequestResponseModelCopyWithImpl<$Res>
    implements _$PrintRequestResponseModelCopyWith<$Res> {
  __$PrintRequestResponseModelCopyWithImpl(this._self, this._then);

  final _PrintRequestResponseModel _self;
  final $Res Function(_PrintRequestResponseModel) _then;

  /// Create a copy of PrintRequestResponseModel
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
    return _then(_PrintRequestResponseModel(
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
              as PrintRequestMeta?,
      data: freezed == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PrintRequestItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of PrintRequestResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrintRequestMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $PrintRequestMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$PrintRequestItem {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "eventId")
  String? get eventId;
  @JsonKey(name: "eventName")
  String? get eventName;
  @JsonKey(name: "clientId")
  String? get clientId;
  @JsonKey(name: "clientName")
  String? get clientName;
  @JsonKey(name: "status")
  String? get status;
  @JsonKey(name: "numberOfPhotos")
  int? get numberOfPhotos;
  @JsonKey(name: "isAllPhotos")
  bool? get isAllPhotos;
  @JsonKey(name: "totalCost")
  dynamic get totalCost;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "updatedAt")
  DateTime? get updatedAt;

  /// Create a copy of PrintRequestItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PrintRequestItemCopyWith<PrintRequestItem> get copyWith =>
      _$PrintRequestItemCopyWithImpl<PrintRequestItem>(
          this as PrintRequestItem, _$identity);

  /// Serializes this PrintRequestItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrintRequestItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.numberOfPhotos, numberOfPhotos) ||
                other.numberOfPhotos == numberOfPhotos) &&
            (identical(other.isAllPhotos, isAllPhotos) ||
                other.isAllPhotos == isAllPhotos) &&
            const DeepCollectionEquality().equals(other.totalCost, totalCost) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      eventId,
      eventName,
      clientId,
      clientName,
      status,
      numberOfPhotos,
      isAllPhotos,
      const DeepCollectionEquality().hash(totalCost),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PrintRequestItem(id: $id, eventId: $eventId, eventName: $eventName, clientId: $clientId, clientName: $clientName, status: $status, numberOfPhotos: $numberOfPhotos, isAllPhotos: $isAllPhotos, totalCost: $totalCost, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PrintRequestItemCopyWith<$Res> {
  factory $PrintRequestItemCopyWith(
          PrintRequestItem value, $Res Function(PrintRequestItem) _then) =
      _$PrintRequestItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "eventId") String? eventId,
      @JsonKey(name: "eventName") String? eventName,
      @JsonKey(name: "clientId") String? clientId,
      @JsonKey(name: "clientName") String? clientName,
      @JsonKey(name: "status") String? status,
      @JsonKey(name: "numberOfPhotos") int? numberOfPhotos,
      @JsonKey(name: "isAllPhotos") bool? isAllPhotos,
      @JsonKey(name: "totalCost") dynamic totalCost,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
}

/// @nodoc
class _$PrintRequestItemCopyWithImpl<$Res>
    implements $PrintRequestItemCopyWith<$Res> {
  _$PrintRequestItemCopyWithImpl(this._self, this._then);

  final PrintRequestItem _self;
  final $Res Function(PrintRequestItem) _then;

  /// Create a copy of PrintRequestItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? eventId = freezed,
    Object? eventName = freezed,
    Object? clientId = freezed,
    Object? clientName = freezed,
    Object? status = freezed,
    Object? numberOfPhotos = freezed,
    Object? isAllPhotos = freezed,
    Object? totalCost = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      clientId: freezed == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as String?,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      numberOfPhotos: freezed == numberOfPhotos
          ? _self.numberOfPhotos
          : numberOfPhotos // ignore: cast_nullable_to_non_nullable
              as int?,
      isAllPhotos: freezed == isAllPhotos
          ? _self.isAllPhotos
          : isAllPhotos // ignore: cast_nullable_to_non_nullable
              as bool?,
      totalCost: freezed == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as dynamic,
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

/// Adds pattern-matching-related methods to [PrintRequestItem].
extension PrintRequestItemPatterns on PrintRequestItem {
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
    TResult Function(_PrintRequestItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrintRequestItem() when $default != null:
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
    TResult Function(_PrintRequestItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestItem():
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
    TResult? Function(_PrintRequestItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestItem() when $default != null:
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
            @JsonKey(name: "eventId") String? eventId,
            @JsonKey(name: "eventName") String? eventName,
            @JsonKey(name: "clientId") String? clientId,
            @JsonKey(name: "clientName") String? clientName,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "numberOfPhotos") int? numberOfPhotos,
            @JsonKey(name: "isAllPhotos") bool? isAllPhotos,
            @JsonKey(name: "totalCost") dynamic totalCost,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrintRequestItem() when $default != null:
        return $default(
            _that.id,
            _that.eventId,
            _that.eventName,
            _that.clientId,
            _that.clientName,
            _that.status,
            _that.numberOfPhotos,
            _that.isAllPhotos,
            _that.totalCost,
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
            @JsonKey(name: "eventId") String? eventId,
            @JsonKey(name: "eventName") String? eventName,
            @JsonKey(name: "clientId") String? clientId,
            @JsonKey(name: "clientName") String? clientName,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "numberOfPhotos") int? numberOfPhotos,
            @JsonKey(name: "isAllPhotos") bool? isAllPhotos,
            @JsonKey(name: "totalCost") dynamic totalCost,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestItem():
        return $default(
            _that.id,
            _that.eventId,
            _that.eventName,
            _that.clientId,
            _that.clientName,
            _that.status,
            _that.numberOfPhotos,
            _that.isAllPhotos,
            _that.totalCost,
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
            @JsonKey(name: "eventId") String? eventId,
            @JsonKey(name: "eventName") String? eventName,
            @JsonKey(name: "clientId") String? clientId,
            @JsonKey(name: "clientName") String? clientName,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "numberOfPhotos") int? numberOfPhotos,
            @JsonKey(name: "isAllPhotos") bool? isAllPhotos,
            @JsonKey(name: "totalCost") dynamic totalCost,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestItem() when $default != null:
        return $default(
            _that.id,
            _that.eventId,
            _that.eventName,
            _that.clientId,
            _that.clientName,
            _that.status,
            _that.numberOfPhotos,
            _that.isAllPhotos,
            _that.totalCost,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PrintRequestItem implements PrintRequestItem {
  const _PrintRequestItem(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "eventId") this.eventId,
      @JsonKey(name: "eventName") this.eventName,
      @JsonKey(name: "clientId") this.clientId,
      @JsonKey(name: "clientName") this.clientName,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "numberOfPhotos") this.numberOfPhotos,
      @JsonKey(name: "isAllPhotos") this.isAllPhotos,
      @JsonKey(name: "totalCost") this.totalCost,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "updatedAt") this.updatedAt});
  factory _PrintRequestItem.fromJson(Map<String, dynamic> json) =>
      _$PrintRequestItemFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "eventId")
  final String? eventId;
  @override
  @JsonKey(name: "eventName")
  final String? eventName;
  @override
  @JsonKey(name: "clientId")
  final String? clientId;
  @override
  @JsonKey(name: "clientName")
  final String? clientName;
  @override
  @JsonKey(name: "status")
  final String? status;
  @override
  @JsonKey(name: "numberOfPhotos")
  final int? numberOfPhotos;
  @override
  @JsonKey(name: "isAllPhotos")
  final bool? isAllPhotos;
  @override
  @JsonKey(name: "totalCost")
  final dynamic totalCost;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updatedAt")
  final DateTime? updatedAt;

  /// Create a copy of PrintRequestItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PrintRequestItemCopyWith<_PrintRequestItem> get copyWith =>
      __$PrintRequestItemCopyWithImpl<_PrintRequestItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PrintRequestItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PrintRequestItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.numberOfPhotos, numberOfPhotos) ||
                other.numberOfPhotos == numberOfPhotos) &&
            (identical(other.isAllPhotos, isAllPhotos) ||
                other.isAllPhotos == isAllPhotos) &&
            const DeepCollectionEquality().equals(other.totalCost, totalCost) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      eventId,
      eventName,
      clientId,
      clientName,
      status,
      numberOfPhotos,
      isAllPhotos,
      const DeepCollectionEquality().hash(totalCost),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PrintRequestItem(id: $id, eventId: $eventId, eventName: $eventName, clientId: $clientId, clientName: $clientName, status: $status, numberOfPhotos: $numberOfPhotos, isAllPhotos: $isAllPhotos, totalCost: $totalCost, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PrintRequestItemCopyWith<$Res>
    implements $PrintRequestItemCopyWith<$Res> {
  factory _$PrintRequestItemCopyWith(
          _PrintRequestItem value, $Res Function(_PrintRequestItem) _then) =
      __$PrintRequestItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "eventId") String? eventId,
      @JsonKey(name: "eventName") String? eventName,
      @JsonKey(name: "clientId") String? clientId,
      @JsonKey(name: "clientName") String? clientName,
      @JsonKey(name: "status") String? status,
      @JsonKey(name: "numberOfPhotos") int? numberOfPhotos,
      @JsonKey(name: "isAllPhotos") bool? isAllPhotos,
      @JsonKey(name: "totalCost") dynamic totalCost,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
}

/// @nodoc
class __$PrintRequestItemCopyWithImpl<$Res>
    implements _$PrintRequestItemCopyWith<$Res> {
  __$PrintRequestItemCopyWithImpl(this._self, this._then);

  final _PrintRequestItem _self;
  final $Res Function(_PrintRequestItem) _then;

  /// Create a copy of PrintRequestItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? eventId = freezed,
    Object? eventName = freezed,
    Object? clientId = freezed,
    Object? clientName = freezed,
    Object? status = freezed,
    Object? numberOfPhotos = freezed,
    Object? isAllPhotos = freezed,
    Object? totalCost = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_PrintRequestItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      clientId: freezed == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as String?,
      clientName: freezed == clientName
          ? _self.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      numberOfPhotos: freezed == numberOfPhotos
          ? _self.numberOfPhotos
          : numberOfPhotos // ignore: cast_nullable_to_non_nullable
              as int?,
      isAllPhotos: freezed == isAllPhotos
          ? _self.isAllPhotos
          : isAllPhotos // ignore: cast_nullable_to_non_nullable
              as bool?,
      totalCost: freezed == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as dynamic,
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
mixin _$PrintRequestMeta {
  @JsonKey(name: "total")
  int? get total;
  @JsonKey(name: "page")
  int? get page;
  @JsonKey(name: "size")
  int? get size;

  /// Create a copy of PrintRequestMeta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PrintRequestMetaCopyWith<PrintRequestMeta> get copyWith =>
      _$PrintRequestMetaCopyWithImpl<PrintRequestMeta>(
          this as PrintRequestMeta, _$identity);

  /// Serializes this PrintRequestMeta to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrintRequestMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'PrintRequestMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class $PrintRequestMetaCopyWith<$Res> {
  factory $PrintRequestMetaCopyWith(
          PrintRequestMeta value, $Res Function(PrintRequestMeta) _then) =
      _$PrintRequestMetaCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class _$PrintRequestMetaCopyWithImpl<$Res>
    implements $PrintRequestMetaCopyWith<$Res> {
  _$PrintRequestMetaCopyWithImpl(this._self, this._then);

  final PrintRequestMeta _self;
  final $Res Function(PrintRequestMeta) _then;

  /// Create a copy of PrintRequestMeta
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

/// Adds pattern-matching-related methods to [PrintRequestMeta].
extension PrintRequestMetaPatterns on PrintRequestMeta {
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
    TResult Function(_PrintRequestMeta value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrintRequestMeta() when $default != null:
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
    TResult Function(_PrintRequestMeta value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestMeta():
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
    TResult? Function(_PrintRequestMeta value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrintRequestMeta() when $default != null:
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
      case _PrintRequestMeta() when $default != null:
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
      case _PrintRequestMeta():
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
      case _PrintRequestMeta() when $default != null:
        return $default(_that.total, _that.page, _that.size);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PrintRequestMeta implements PrintRequestMeta {
  const _PrintRequestMeta(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "page") this.page,
      @JsonKey(name: "size") this.size});
  factory _PrintRequestMeta.fromJson(Map<String, dynamic> json) =>
      _$PrintRequestMetaFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "page")
  final int? page;
  @override
  @JsonKey(name: "size")
  final int? size;

  /// Create a copy of PrintRequestMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PrintRequestMetaCopyWith<_PrintRequestMeta> get copyWith =>
      __$PrintRequestMetaCopyWithImpl<_PrintRequestMeta>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PrintRequestMetaToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PrintRequestMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'PrintRequestMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class _$PrintRequestMetaCopyWith<$Res>
    implements $PrintRequestMetaCopyWith<$Res> {
  factory _$PrintRequestMetaCopyWith(
          _PrintRequestMeta value, $Res Function(_PrintRequestMeta) _then) =
      __$PrintRequestMetaCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class __$PrintRequestMetaCopyWithImpl<$Res>
    implements _$PrintRequestMetaCopyWith<$Res> {
  __$PrintRequestMetaCopyWithImpl(this._self, this._then);

  final _PrintRequestMeta _self;
  final $Res Function(_PrintRequestMeta) _then;

  /// Create a copy of PrintRequestMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = freezed,
    Object? page = freezed,
    Object? size = freezed,
  }) {
    return _then(_PrintRequestMeta(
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
