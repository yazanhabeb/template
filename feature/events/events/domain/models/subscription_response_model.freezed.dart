// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubscriptionResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  Meta? get meta;
  @JsonKey(name: "data")
  List<SubscriptionDatum>? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of SubscriptionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscriptionResponseModelCopyWith<SubscriptionResponseModel> get copyWith =>
      _$SubscriptionResponseModelCopyWithImpl<SubscriptionResponseModel>(
          this as SubscriptionResponseModel, _$identity);

  /// Serializes this SubscriptionResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubscriptionResponseModel &&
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
    return 'SubscriptionResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $SubscriptionResponseModelCopyWith<$Res> {
  factory $SubscriptionResponseModelCopyWith(SubscriptionResponseModel value,
          $Res Function(SubscriptionResponseModel) _then) =
      _$SubscriptionResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") List<SubscriptionDatum>? data,
      @JsonKey(name: "errors") dynamic errors});

  $MetaCopyWith<$Res>? get meta;
}

/// @nodoc
class _$SubscriptionResponseModelCopyWithImpl<$Res>
    implements $SubscriptionResponseModelCopyWith<$Res> {
  _$SubscriptionResponseModelCopyWithImpl(this._self, this._then);

  final SubscriptionResponseModel _self;
  final $Res Function(SubscriptionResponseModel) _then;

  /// Create a copy of SubscriptionResponseModel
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
              as List<SubscriptionDatum>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of SubscriptionResponseModel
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
}

/// Adds pattern-matching-related methods to [SubscriptionResponseModel].
extension SubscriptionResponseModelPatterns on SubscriptionResponseModel {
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
    TResult Function(_SubscriptionResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionResponseModel() when $default != null:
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
    TResult Function(_SubscriptionResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionResponseModel():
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
    TResult? Function(_SubscriptionResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionResponseModel() when $default != null:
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
            @JsonKey(name: "data") List<SubscriptionDatum>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionResponseModel() when $default != null:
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
            @JsonKey(name: "data") List<SubscriptionDatum>? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionResponseModel():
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
            @JsonKey(name: "data") List<SubscriptionDatum>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubscriptionResponseModel implements SubscriptionResponseModel {
  const _SubscriptionResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") final List<SubscriptionDatum>? data,
      @JsonKey(name: "errors") this.errors})
      : _data = data;
  factory _SubscriptionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionResponseModelFromJson(json);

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
  final List<SubscriptionDatum>? _data;
  @override
  @JsonKey(name: "data")
  List<SubscriptionDatum>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of SubscriptionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubscriptionResponseModelCopyWith<_SubscriptionResponseModel>
      get copyWith =>
          __$SubscriptionResponseModelCopyWithImpl<_SubscriptionResponseModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubscriptionResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubscriptionResponseModel &&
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
    return 'SubscriptionResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$SubscriptionResponseModelCopyWith<$Res>
    implements $SubscriptionResponseModelCopyWith<$Res> {
  factory _$SubscriptionResponseModelCopyWith(_SubscriptionResponseModel value,
          $Res Function(_SubscriptionResponseModel) _then) =
      __$SubscriptionResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") List<SubscriptionDatum>? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $MetaCopyWith<$Res>? get meta;
}

/// @nodoc
class __$SubscriptionResponseModelCopyWithImpl<$Res>
    implements _$SubscriptionResponseModelCopyWith<$Res> {
  __$SubscriptionResponseModelCopyWithImpl(this._self, this._then);

  final _SubscriptionResponseModel _self;
  final $Res Function(_SubscriptionResponseModel) _then;

  /// Create a copy of SubscriptionResponseModel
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
    return _then(_SubscriptionResponseModel(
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
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionDatum>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of SubscriptionResponseModel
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
}

/// @nodoc
mixin _$SubscriptionDatum {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "guestLimit")
  int? get guestLimit;
  @JsonKey(name: "shotsLimit")
  int? get shotsLimit;
  @JsonKey(name: "price")
  String? get price;
  @JsonKey(name: "status")
  String? get status;
  @JsonKey(name: "paymentId")
  dynamic get paymentId;
  @JsonKey(name: "eventId")
  String? get eventId;
  @JsonKey(name: "pricePackageId")
  String? get pricePackageId;
  @JsonKey(name: "pricePackage")
  PricePackage? get pricePackage;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "updatedAt")
  DateTime? get updatedAt;
  @JsonKey(name: "deletedAt")
  dynamic get deletedAt;
  @JsonKey(name: "isPaid")
  bool? get isPaid;
  @JsonKey(name: "paidAt")
  dynamic get paidAt;

  /// Create a copy of SubscriptionDatum
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscriptionDatumCopyWith<SubscriptionDatum> get copyWith =>
      _$SubscriptionDatumCopyWithImpl<SubscriptionDatum>(
          this as SubscriptionDatum, _$identity);

  /// Serializes this SubscriptionDatum to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubscriptionDatum &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.guestLimit, guestLimit) ||
                other.guestLimit == guestLimit) &&
            (identical(other.shotsLimit, shotsLimit) ||
                other.shotsLimit == shotsLimit) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.paymentId, paymentId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.pricePackageId, pricePackageId) ||
                other.pricePackageId == pricePackageId) &&
            (identical(other.pricePackage, pricePackage) ||
                other.pricePackage == pricePackage) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.deletedAt, deletedAt) &&
            (identical(other.isPaid, isPaid) || other.isPaid == isPaid) &&
            const DeepCollectionEquality().equals(other.paidAt, paidAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      guestLimit,
      shotsLimit,
      price,
      status,
      const DeepCollectionEquality().hash(paymentId),
      eventId,
      pricePackageId,
      pricePackage,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(deletedAt),
      isPaid,
      const DeepCollectionEquality().hash(paidAt));

  @override
  String toString() {
    return 'SubscriptionDatum(id: $id, guestLimit: $guestLimit, shotsLimit: $shotsLimit, price: $price, status: $status, paymentId: $paymentId, eventId: $eventId, pricePackageId: $pricePackageId, pricePackage: $pricePackage, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, isPaid: $isPaid, paidAt: $paidAt)';
  }
}

/// @nodoc
abstract mixin class $SubscriptionDatumCopyWith<$Res> {
  factory $SubscriptionDatumCopyWith(
          SubscriptionDatum value, $Res Function(SubscriptionDatum) _then) =
      _$SubscriptionDatumCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "guestLimit") int? guestLimit,
      @JsonKey(name: "shotsLimit") int? shotsLimit,
      @JsonKey(name: "price") String? price,
      @JsonKey(name: "status") String? status,
      @JsonKey(name: "paymentId") dynamic paymentId,
      @JsonKey(name: "eventId") String? eventId,
      @JsonKey(name: "pricePackageId") String? pricePackageId,
      @JsonKey(name: "pricePackage") PricePackage? pricePackage,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt,
      @JsonKey(name: "deletedAt") dynamic deletedAt,
      @JsonKey(name: "isPaid") bool? isPaid,
      @JsonKey(name: "paidAt") dynamic paidAt});

  $PricePackageCopyWith<$Res>? get pricePackage;
}

/// @nodoc
class _$SubscriptionDatumCopyWithImpl<$Res>
    implements $SubscriptionDatumCopyWith<$Res> {
  _$SubscriptionDatumCopyWithImpl(this._self, this._then);

  final SubscriptionDatum _self;
  final $Res Function(SubscriptionDatum) _then;

  /// Create a copy of SubscriptionDatum
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? guestLimit = freezed,
    Object? shotsLimit = freezed,
    Object? price = freezed,
    Object? status = freezed,
    Object? paymentId = freezed,
    Object? eventId = freezed,
    Object? pricePackageId = freezed,
    Object? pricePackage = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
    Object? isPaid = freezed,
    Object? paidAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      guestLimit: freezed == guestLimit
          ? _self.guestLimit
          : guestLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      shotsLimit: freezed == shotsLimit
          ? _self.shotsLimit
          : shotsLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentId: freezed == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      pricePackageId: freezed == pricePackageId
          ? _self.pricePackageId
          : pricePackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      pricePackage: freezed == pricePackage
          ? _self.pricePackage
          : pricePackage // ignore: cast_nullable_to_non_nullable
              as PricePackage?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isPaid: freezed == isPaid
          ? _self.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool?,
      paidAt: freezed == paidAt
          ? _self.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of SubscriptionDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PricePackageCopyWith<$Res>? get pricePackage {
    if (_self.pricePackage == null) {
      return null;
    }

    return $PricePackageCopyWith<$Res>(_self.pricePackage!, (value) {
      return _then(_self.copyWith(pricePackage: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SubscriptionDatum].
extension SubscriptionDatumPatterns on SubscriptionDatum {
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
    TResult Function(_SubscriptionDatum value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionDatum() when $default != null:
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
    TResult Function(_SubscriptionDatum value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionDatum():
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
    TResult? Function(_SubscriptionDatum value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionDatum() when $default != null:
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
            @JsonKey(name: "guestLimit") int? guestLimit,
            @JsonKey(name: "shotsLimit") int? shotsLimit,
            @JsonKey(name: "price") String? price,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "paymentId") dynamic paymentId,
            @JsonKey(name: "eventId") String? eventId,
            @JsonKey(name: "pricePackageId") String? pricePackageId,
            @JsonKey(name: "pricePackage") PricePackage? pricePackage,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt,
            @JsonKey(name: "deletedAt") dynamic deletedAt,
            @JsonKey(name: "isPaid") bool? isPaid,
            @JsonKey(name: "paidAt") dynamic paidAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionDatum() when $default != null:
        return $default(
            _that.id,
            _that.guestLimit,
            _that.shotsLimit,
            _that.price,
            _that.status,
            _that.paymentId,
            _that.eventId,
            _that.pricePackageId,
            _that.pricePackage,
            _that.createdAt,
            _that.updatedAt,
            _that.deletedAt,
            _that.isPaid,
            _that.paidAt);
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
            @JsonKey(name: "guestLimit") int? guestLimit,
            @JsonKey(name: "shotsLimit") int? shotsLimit,
            @JsonKey(name: "price") String? price,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "paymentId") dynamic paymentId,
            @JsonKey(name: "eventId") String? eventId,
            @JsonKey(name: "pricePackageId") String? pricePackageId,
            @JsonKey(name: "pricePackage") PricePackage? pricePackage,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt,
            @JsonKey(name: "deletedAt") dynamic deletedAt,
            @JsonKey(name: "isPaid") bool? isPaid,
            @JsonKey(name: "paidAt") dynamic paidAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionDatum():
        return $default(
            _that.id,
            _that.guestLimit,
            _that.shotsLimit,
            _that.price,
            _that.status,
            _that.paymentId,
            _that.eventId,
            _that.pricePackageId,
            _that.pricePackage,
            _that.createdAt,
            _that.updatedAt,
            _that.deletedAt,
            _that.isPaid,
            _that.paidAt);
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
            @JsonKey(name: "guestLimit") int? guestLimit,
            @JsonKey(name: "shotsLimit") int? shotsLimit,
            @JsonKey(name: "price") String? price,
            @JsonKey(name: "status") String? status,
            @JsonKey(name: "paymentId") dynamic paymentId,
            @JsonKey(name: "eventId") String? eventId,
            @JsonKey(name: "pricePackageId") String? pricePackageId,
            @JsonKey(name: "pricePackage") PricePackage? pricePackage,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt,
            @JsonKey(name: "deletedAt") dynamic deletedAt,
            @JsonKey(name: "isPaid") bool? isPaid,
            @JsonKey(name: "paidAt") dynamic paidAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionDatum() when $default != null:
        return $default(
            _that.id,
            _that.guestLimit,
            _that.shotsLimit,
            _that.price,
            _that.status,
            _that.paymentId,
            _that.eventId,
            _that.pricePackageId,
            _that.pricePackage,
            _that.createdAt,
            _that.updatedAt,
            _that.deletedAt,
            _that.isPaid,
            _that.paidAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SubscriptionDatum implements SubscriptionDatum {
  const _SubscriptionDatum(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "guestLimit") this.guestLimit,
      @JsonKey(name: "shotsLimit") this.shotsLimit,
      @JsonKey(name: "price") this.price,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "paymentId") this.paymentId,
      @JsonKey(name: "eventId") this.eventId,
      @JsonKey(name: "pricePackageId") this.pricePackageId,
      @JsonKey(name: "pricePackage") this.pricePackage,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "updatedAt") this.updatedAt,
      @JsonKey(name: "deletedAt") this.deletedAt,
      @JsonKey(name: "isPaid") this.isPaid,
      @JsonKey(name: "paidAt") this.paidAt});
  factory _SubscriptionDatum.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDatumFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "guestLimit")
  final int? guestLimit;
  @override
  @JsonKey(name: "shotsLimit")
  final int? shotsLimit;
  @override
  @JsonKey(name: "price")
  final String? price;
  @override
  @JsonKey(name: "status")
  final String? status;
  @override
  @JsonKey(name: "paymentId")
  final dynamic paymentId;
  @override
  @JsonKey(name: "eventId")
  final String? eventId;
  @override
  @JsonKey(name: "pricePackageId")
  final String? pricePackageId;
  @override
  @JsonKey(name: "pricePackage")
  final PricePackage? pricePackage;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updatedAt")
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "deletedAt")
  final dynamic deletedAt;
  @override
  @JsonKey(name: "isPaid")
  final bool? isPaid;
  @override
  @JsonKey(name: "paidAt")
  final dynamic paidAt;

  /// Create a copy of SubscriptionDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubscriptionDatumCopyWith<_SubscriptionDatum> get copyWith =>
      __$SubscriptionDatumCopyWithImpl<_SubscriptionDatum>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubscriptionDatumToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubscriptionDatum &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.guestLimit, guestLimit) ||
                other.guestLimit == guestLimit) &&
            (identical(other.shotsLimit, shotsLimit) ||
                other.shotsLimit == shotsLimit) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.paymentId, paymentId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.pricePackageId, pricePackageId) ||
                other.pricePackageId == pricePackageId) &&
            (identical(other.pricePackage, pricePackage) ||
                other.pricePackage == pricePackage) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.deletedAt, deletedAt) &&
            (identical(other.isPaid, isPaid) || other.isPaid == isPaid) &&
            const DeepCollectionEquality().equals(other.paidAt, paidAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      guestLimit,
      shotsLimit,
      price,
      status,
      const DeepCollectionEquality().hash(paymentId),
      eventId,
      pricePackageId,
      pricePackage,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(deletedAt),
      isPaid,
      const DeepCollectionEquality().hash(paidAt));

  @override
  String toString() {
    return 'SubscriptionDatum(id: $id, guestLimit: $guestLimit, shotsLimit: $shotsLimit, price: $price, status: $status, paymentId: $paymentId, eventId: $eventId, pricePackageId: $pricePackageId, pricePackage: $pricePackage, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, isPaid: $isPaid, paidAt: $paidAt)';
  }
}

/// @nodoc
abstract mixin class _$SubscriptionDatumCopyWith<$Res>
    implements $SubscriptionDatumCopyWith<$Res> {
  factory _$SubscriptionDatumCopyWith(
          _SubscriptionDatum value, $Res Function(_SubscriptionDatum) _then) =
      __$SubscriptionDatumCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "guestLimit") int? guestLimit,
      @JsonKey(name: "shotsLimit") int? shotsLimit,
      @JsonKey(name: "price") String? price,
      @JsonKey(name: "status") String? status,
      @JsonKey(name: "paymentId") dynamic paymentId,
      @JsonKey(name: "eventId") String? eventId,
      @JsonKey(name: "pricePackageId") String? pricePackageId,
      @JsonKey(name: "pricePackage") PricePackage? pricePackage,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt,
      @JsonKey(name: "deletedAt") dynamic deletedAt,
      @JsonKey(name: "isPaid") bool? isPaid,
      @JsonKey(name: "paidAt") dynamic paidAt});

  @override
  $PricePackageCopyWith<$Res>? get pricePackage;
}

/// @nodoc
class __$SubscriptionDatumCopyWithImpl<$Res>
    implements _$SubscriptionDatumCopyWith<$Res> {
  __$SubscriptionDatumCopyWithImpl(this._self, this._then);

  final _SubscriptionDatum _self;
  final $Res Function(_SubscriptionDatum) _then;

  /// Create a copy of SubscriptionDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? guestLimit = freezed,
    Object? shotsLimit = freezed,
    Object? price = freezed,
    Object? status = freezed,
    Object? paymentId = freezed,
    Object? eventId = freezed,
    Object? pricePackageId = freezed,
    Object? pricePackage = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
    Object? isPaid = freezed,
    Object? paidAt = freezed,
  }) {
    return _then(_SubscriptionDatum(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      guestLimit: freezed == guestLimit
          ? _self.guestLimit
          : guestLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      shotsLimit: freezed == shotsLimit
          ? _self.shotsLimit
          : shotsLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentId: freezed == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      pricePackageId: freezed == pricePackageId
          ? _self.pricePackageId
          : pricePackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      pricePackage: freezed == pricePackage
          ? _self.pricePackage
          : pricePackage // ignore: cast_nullable_to_non_nullable
              as PricePackage?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isPaid: freezed == isPaid
          ? _self.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool?,
      paidAt: freezed == paidAt
          ? _self.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of SubscriptionDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PricePackageCopyWith<$Res>? get pricePackage {
    if (_self.pricePackage == null) {
      return null;
    }

    return $PricePackageCopyWith<$Res>(_self.pricePackage!, (value) {
      return _then(_self.copyWith(pricePackage: value));
    });
  }
}

// dart format on
