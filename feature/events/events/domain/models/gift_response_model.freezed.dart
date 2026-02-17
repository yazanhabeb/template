// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gift_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GiftResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  GiftMeta? get meta;
  @JsonKey(name: "data")
  List<GiftItem>? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of GiftResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiftResponseModelCopyWith<GiftResponseModel> get copyWith =>
      _$GiftResponseModelCopyWithImpl<GiftResponseModel>(
          this as GiftResponseModel, _$identity);

  /// Serializes this GiftResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiftResponseModel &&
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
    return 'GiftResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $GiftResponseModelCopyWith<$Res> {
  factory $GiftResponseModelCopyWith(
          GiftResponseModel value, $Res Function(GiftResponseModel) _then) =
      _$GiftResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") GiftMeta? meta,
      @JsonKey(name: "data") List<GiftItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  $GiftMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class _$GiftResponseModelCopyWithImpl<$Res>
    implements $GiftResponseModelCopyWith<$Res> {
  _$GiftResponseModelCopyWithImpl(this._self, this._then);

  final GiftResponseModel _self;
  final $Res Function(GiftResponseModel) _then;

  /// Create a copy of GiftResponseModel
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
              as GiftMeta?,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<GiftItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of GiftResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiftMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $GiftMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GiftResponseModel].
extension GiftResponseModelPatterns on GiftResponseModel {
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
    TResult Function(_GiftResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftResponseModel() when $default != null:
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
    TResult Function(_GiftResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftResponseModel():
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
    TResult? Function(_GiftResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftResponseModel() when $default != null:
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
            @JsonKey(name: "meta") GiftMeta? meta,
            @JsonKey(name: "data") List<GiftItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftResponseModel() when $default != null:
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
            @JsonKey(name: "meta") GiftMeta? meta,
            @JsonKey(name: "data") List<GiftItem>? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftResponseModel():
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
            @JsonKey(name: "meta") GiftMeta? meta,
            @JsonKey(name: "data") List<GiftItem>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GiftResponseModel implements GiftResponseModel {
  const _GiftResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") final List<GiftItem>? data,
      @JsonKey(name: "errors") this.errors})
      : _data = data;
  factory _GiftResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GiftResponseModelFromJson(json);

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
  final GiftMeta? meta;
  final List<GiftItem>? _data;
  @override
  @JsonKey(name: "data")
  List<GiftItem>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of GiftResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GiftResponseModelCopyWith<_GiftResponseModel> get copyWith =>
      __$GiftResponseModelCopyWithImpl<_GiftResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GiftResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GiftResponseModel &&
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
    return 'GiftResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$GiftResponseModelCopyWith<$Res>
    implements $GiftResponseModelCopyWith<$Res> {
  factory _$GiftResponseModelCopyWith(
          _GiftResponseModel value, $Res Function(_GiftResponseModel) _then) =
      __$GiftResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") GiftMeta? meta,
      @JsonKey(name: "data") List<GiftItem>? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $GiftMetaCopyWith<$Res>? get meta;
}

/// @nodoc
class __$GiftResponseModelCopyWithImpl<$Res>
    implements _$GiftResponseModelCopyWith<$Res> {
  __$GiftResponseModelCopyWithImpl(this._self, this._then);

  final _GiftResponseModel _self;
  final $Res Function(_GiftResponseModel) _then;

  /// Create a copy of GiftResponseModel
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
    return _then(_GiftResponseModel(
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
              as GiftMeta?,
      data: freezed == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<GiftItem>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of GiftResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiftMetaCopyWith<$Res>? get meta {
    if (_self.meta == null) {
      return null;
    }

    return $GiftMetaCopyWith<$Res>(_self.meta!, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// @nodoc
mixin _$GiftItem {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "giftId")
  String? get giftId;
  @JsonKey(name: "paymentId")
  String? get paymentId;
  @JsonKey(name: "paymentUrl")
  String? get paymentUrl;
  @JsonKey(name: "telrOrderRef")
  String? get telrOrderRef;
  @JsonKey(name: "amount")
  dynamic get amount;
  @JsonKey(name: "currency")
  String? get currency;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "transactionId")
  dynamic get transactionId;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "updatedAt")
  DateTime? get updatedAt;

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
            (identical(other.giftId, giftId) || other.giftId == giftId) &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.paymentUrl, paymentUrl) ||
                other.paymentUrl == paymentUrl) &&
            (identical(other.telrOrderRef, telrOrderRef) ||
                other.telrOrderRef == telrOrderRef) &&
            const DeepCollectionEquality().equals(other.amount, amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality()
                .equals(other.transactionId, transactionId) &&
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
      giftId,
      paymentId,
      paymentUrl,
      telrOrderRef,
      const DeepCollectionEquality().hash(amount),
      currency,
      message,
      const DeepCollectionEquality().hash(transactionId),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'GiftItem(id: $id, giftId: $giftId, paymentId: $paymentId, paymentUrl: $paymentUrl, telrOrderRef: $telrOrderRef, amount: $amount, currency: $currency, message: $message, transactionId: $transactionId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $GiftItemCopyWith<$Res> {
  factory $GiftItemCopyWith(GiftItem value, $Res Function(GiftItem) _then) =
      _$GiftItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "giftId") String? giftId,
      @JsonKey(name: "paymentId") String? paymentId,
      @JsonKey(name: "paymentUrl") String? paymentUrl,
      @JsonKey(name: "telrOrderRef") String? telrOrderRef,
      @JsonKey(name: "amount") dynamic amount,
      @JsonKey(name: "currency") String? currency,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "transactionId") dynamic transactionId,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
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
    Object? giftId = freezed,
    Object? paymentId = freezed,
    Object? paymentUrl = freezed,
    Object? telrOrderRef = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? message = freezed,
    Object? transactionId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      giftId: freezed == giftId
          ? _self.giftId
          : giftId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentId: freezed == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentUrl: freezed == paymentUrl
          ? _self.paymentUrl
          : paymentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      telrOrderRef: freezed == telrOrderRef
          ? _self.telrOrderRef
          : telrOrderRef // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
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
            @JsonKey(name: "giftId") String? giftId,
            @JsonKey(name: "paymentId") String? paymentId,
            @JsonKey(name: "paymentUrl") String? paymentUrl,
            @JsonKey(name: "telrOrderRef") String? telrOrderRef,
            @JsonKey(name: "amount") dynamic amount,
            @JsonKey(name: "currency") String? currency,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "transactionId") dynamic transactionId,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftItem() when $default != null:
        return $default(
            _that.id,
            _that.giftId,
            _that.paymentId,
            _that.paymentUrl,
            _that.telrOrderRef,
            _that.amount,
            _that.currency,
            _that.message,
            _that.transactionId,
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
            @JsonKey(name: "giftId") String? giftId,
            @JsonKey(name: "paymentId") String? paymentId,
            @JsonKey(name: "paymentUrl") String? paymentUrl,
            @JsonKey(name: "telrOrderRef") String? telrOrderRef,
            @JsonKey(name: "amount") dynamic amount,
            @JsonKey(name: "currency") String? currency,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "transactionId") dynamic transactionId,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftItem():
        return $default(
            _that.id,
            _that.giftId,
            _that.paymentId,
            _that.paymentUrl,
            _that.telrOrderRef,
            _that.amount,
            _that.currency,
            _that.message,
            _that.transactionId,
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
            @JsonKey(name: "giftId") String? giftId,
            @JsonKey(name: "paymentId") String? paymentId,
            @JsonKey(name: "paymentUrl") String? paymentUrl,
            @JsonKey(name: "telrOrderRef") String? telrOrderRef,
            @JsonKey(name: "amount") dynamic amount,
            @JsonKey(name: "currency") String? currency,
            @JsonKey(name: "message") String? message,
            @JsonKey(name: "transactionId") dynamic transactionId,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftItem() when $default != null:
        return $default(
            _that.id,
            _that.giftId,
            _that.paymentId,
            _that.paymentUrl,
            _that.telrOrderRef,
            _that.amount,
            _that.currency,
            _that.message,
            _that.transactionId,
            _that.createdAt,
            _that.updatedAt);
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
      @JsonKey(name: "giftId") this.giftId,
      @JsonKey(name: "paymentId") this.paymentId,
      @JsonKey(name: "paymentUrl") this.paymentUrl,
      @JsonKey(name: "telrOrderRef") this.telrOrderRef,
      @JsonKey(name: "amount") this.amount,
      @JsonKey(name: "currency") this.currency,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "transactionId") this.transactionId,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "updatedAt") this.updatedAt});
  factory _GiftItem.fromJson(Map<String, dynamic> json) =>
      _$GiftItemFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "giftId")
  final String? giftId;
  @override
  @JsonKey(name: "paymentId")
  final String? paymentId;
  @override
  @JsonKey(name: "paymentUrl")
  final String? paymentUrl;
  @override
  @JsonKey(name: "telrOrderRef")
  final String? telrOrderRef;
  @override
  @JsonKey(name: "amount")
  final dynamic amount;
  @override
  @JsonKey(name: "currency")
  final String? currency;
  @override
  @JsonKey(name: "message")
  final String? message;
  @override
  @JsonKey(name: "transactionId")
  final dynamic transactionId;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updatedAt")
  final DateTime? updatedAt;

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
            (identical(other.giftId, giftId) || other.giftId == giftId) &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.paymentUrl, paymentUrl) ||
                other.paymentUrl == paymentUrl) &&
            (identical(other.telrOrderRef, telrOrderRef) ||
                other.telrOrderRef == telrOrderRef) &&
            const DeepCollectionEquality().equals(other.amount, amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality()
                .equals(other.transactionId, transactionId) &&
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
      giftId,
      paymentId,
      paymentUrl,
      telrOrderRef,
      const DeepCollectionEquality().hash(amount),
      currency,
      message,
      const DeepCollectionEquality().hash(transactionId),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'GiftItem(id: $id, giftId: $giftId, paymentId: $paymentId, paymentUrl: $paymentUrl, telrOrderRef: $telrOrderRef, amount: $amount, currency: $currency, message: $message, transactionId: $transactionId, createdAt: $createdAt, updatedAt: $updatedAt)';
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
      @JsonKey(name: "giftId") String? giftId,
      @JsonKey(name: "paymentId") String? paymentId,
      @JsonKey(name: "paymentUrl") String? paymentUrl,
      @JsonKey(name: "telrOrderRef") String? telrOrderRef,
      @JsonKey(name: "amount") dynamic amount,
      @JsonKey(name: "currency") String? currency,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "transactionId") dynamic transactionId,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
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
    Object? giftId = freezed,
    Object? paymentId = freezed,
    Object? paymentUrl = freezed,
    Object? telrOrderRef = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? message = freezed,
    Object? transactionId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_GiftItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      giftId: freezed == giftId
          ? _self.giftId
          : giftId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentId: freezed == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentUrl: freezed == paymentUrl
          ? _self.paymentUrl
          : paymentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      telrOrderRef: freezed == telrOrderRef
          ? _self.telrOrderRef
          : telrOrderRef // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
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
mixin _$GiftMeta {
  @JsonKey(name: "total")
  int? get total;
  @JsonKey(name: "page")
  int? get page;
  @JsonKey(name: "size")
  int? get size;

  /// Create a copy of GiftMeta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiftMetaCopyWith<GiftMeta> get copyWith =>
      _$GiftMetaCopyWithImpl<GiftMeta>(this as GiftMeta, _$identity);

  /// Serializes this GiftMeta to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiftMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'GiftMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class $GiftMetaCopyWith<$Res> {
  factory $GiftMetaCopyWith(GiftMeta value, $Res Function(GiftMeta) _then) =
      _$GiftMetaCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class _$GiftMetaCopyWithImpl<$Res> implements $GiftMetaCopyWith<$Res> {
  _$GiftMetaCopyWithImpl(this._self, this._then);

  final GiftMeta _self;
  final $Res Function(GiftMeta) _then;

  /// Create a copy of GiftMeta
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

/// Adds pattern-matching-related methods to [GiftMeta].
extension GiftMetaPatterns on GiftMeta {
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
    TResult Function(_GiftMeta value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GiftMeta() when $default != null:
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
    TResult Function(_GiftMeta value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftMeta():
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
    TResult? Function(_GiftMeta value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GiftMeta() when $default != null:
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
      case _GiftMeta() when $default != null:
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
      case _GiftMeta():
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
      case _GiftMeta() when $default != null:
        return $default(_that.total, _that.page, _that.size);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GiftMeta implements GiftMeta {
  const _GiftMeta(
      {@JsonKey(name: "total") this.total,
      @JsonKey(name: "page") this.page,
      @JsonKey(name: "size") this.size});
  factory _GiftMeta.fromJson(Map<String, dynamic> json) =>
      _$GiftMetaFromJson(json);

  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "page")
  final int? page;
  @override
  @JsonKey(name: "size")
  final int? size;

  /// Create a copy of GiftMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GiftMetaCopyWith<_GiftMeta> get copyWith =>
      __$GiftMetaCopyWithImpl<_GiftMeta>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GiftMetaToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GiftMeta &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, size);

  @override
  String toString() {
    return 'GiftMeta(total: $total, page: $page, size: $size)';
  }
}

/// @nodoc
abstract mixin class _$GiftMetaCopyWith<$Res>
    implements $GiftMetaCopyWith<$Res> {
  factory _$GiftMetaCopyWith(_GiftMeta value, $Res Function(_GiftMeta) _then) =
      __$GiftMetaCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "total") int? total,
      @JsonKey(name: "page") int? page,
      @JsonKey(name: "size") int? size});
}

/// @nodoc
class __$GiftMetaCopyWithImpl<$Res> implements _$GiftMetaCopyWith<$Res> {
  __$GiftMetaCopyWithImpl(this._self, this._then);

  final _GiftMeta _self;
  final $Res Function(_GiftMeta) _then;

  /// Create a copy of GiftMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = freezed,
    Object? page = freezed,
    Object? size = freezed,
  }) {
    return _then(_GiftMeta(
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
