// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentSessionModel {
  @JsonKey(name: "paymentId")
  String? get paymentId;
  @JsonKey(name: "paymentUrl")
  String? get paymentUrl;
  @JsonKey(name: "telrOrderRef")
  String? get telrOrderRef;
  @JsonKey(name: "amount")
  String? get amount;
  @JsonKey(name: "currency")
  String? get currency;

  /// Create a copy of PaymentSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaymentSessionModelCopyWith<PaymentSessionModel> get copyWith =>
      _$PaymentSessionModelCopyWithImpl<PaymentSessionModel>(
          this as PaymentSessionModel, _$identity);

  /// Serializes this PaymentSessionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaymentSessionModel &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.paymentUrl, paymentUrl) ||
                other.paymentUrl == paymentUrl) &&
            (identical(other.telrOrderRef, telrOrderRef) ||
                other.telrOrderRef == telrOrderRef) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, paymentId, paymentUrl, telrOrderRef, amount, currency);

  @override
  String toString() {
    return 'PaymentSessionModel(paymentId: $paymentId, paymentUrl: $paymentUrl, telrOrderRef: $telrOrderRef, amount: $amount, currency: $currency)';
  }
}

/// @nodoc
abstract mixin class $PaymentSessionModelCopyWith<$Res> {
  factory $PaymentSessionModelCopyWith(
          PaymentSessionModel value, $Res Function(PaymentSessionModel) _then) =
      _$PaymentSessionModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "paymentId") String? paymentId,
      @JsonKey(name: "paymentUrl") String? paymentUrl,
      @JsonKey(name: "telrOrderRef") String? telrOrderRef,
      @JsonKey(name: "amount") String? amount,
      @JsonKey(name: "currency") String? currency});
}

/// @nodoc
class _$PaymentSessionModelCopyWithImpl<$Res>
    implements $PaymentSessionModelCopyWith<$Res> {
  _$PaymentSessionModelCopyWithImpl(this._self, this._then);

  final PaymentSessionModel _self;
  final $Res Function(PaymentSessionModel) _then;

  /// Create a copy of PaymentSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentId = freezed,
    Object? paymentUrl = freezed,
    Object? telrOrderRef = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
  }) {
    return _then(_self.copyWith(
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
              as String?,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PaymentSessionModel].
extension PaymentSessionModelPatterns on PaymentSessionModel {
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
    TResult Function(_PaymentSessionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaymentSessionModel() when $default != null:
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
    TResult Function(_PaymentSessionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentSessionModel():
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
    TResult? Function(_PaymentSessionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentSessionModel() when $default != null:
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
            @JsonKey(name: "paymentId") String? paymentId,
            @JsonKey(name: "paymentUrl") String? paymentUrl,
            @JsonKey(name: "telrOrderRef") String? telrOrderRef,
            @JsonKey(name: "amount") String? amount,
            @JsonKey(name: "currency") String? currency)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaymentSessionModel() when $default != null:
        return $default(_that.paymentId, _that.paymentUrl, _that.telrOrderRef,
            _that.amount, _that.currency);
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
            @JsonKey(name: "paymentId") String? paymentId,
            @JsonKey(name: "paymentUrl") String? paymentUrl,
            @JsonKey(name: "telrOrderRef") String? telrOrderRef,
            @JsonKey(name: "amount") String? amount,
            @JsonKey(name: "currency") String? currency)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentSessionModel():
        return $default(_that.paymentId, _that.paymentUrl, _that.telrOrderRef,
            _that.amount, _that.currency);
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
            @JsonKey(name: "paymentId") String? paymentId,
            @JsonKey(name: "paymentUrl") String? paymentUrl,
            @JsonKey(name: "telrOrderRef") String? telrOrderRef,
            @JsonKey(name: "amount") String? amount,
            @JsonKey(name: "currency") String? currency)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentSessionModel() when $default != null:
        return $default(_that.paymentId, _that.paymentUrl, _that.telrOrderRef,
            _that.amount, _that.currency);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PaymentSessionModel implements PaymentSessionModel {
  const _PaymentSessionModel(
      {@JsonKey(name: "paymentId") this.paymentId,
      @JsonKey(name: "paymentUrl") this.paymentUrl,
      @JsonKey(name: "telrOrderRef") this.telrOrderRef,
      @JsonKey(name: "amount") this.amount,
      @JsonKey(name: "currency") this.currency});
  factory _PaymentSessionModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentSessionModelFromJson(json);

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
  final String? amount;
  @override
  @JsonKey(name: "currency")
  final String? currency;

  /// Create a copy of PaymentSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaymentSessionModelCopyWith<_PaymentSessionModel> get copyWith =>
      __$PaymentSessionModelCopyWithImpl<_PaymentSessionModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PaymentSessionModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaymentSessionModel &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.paymentUrl, paymentUrl) ||
                other.paymentUrl == paymentUrl) &&
            (identical(other.telrOrderRef, telrOrderRef) ||
                other.telrOrderRef == telrOrderRef) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, paymentId, paymentUrl, telrOrderRef, amount, currency);

  @override
  String toString() {
    return 'PaymentSessionModel(paymentId: $paymentId, paymentUrl: $paymentUrl, telrOrderRef: $telrOrderRef, amount: $amount, currency: $currency)';
  }
}

/// @nodoc
abstract mixin class _$PaymentSessionModelCopyWith<$Res>
    implements $PaymentSessionModelCopyWith<$Res> {
  factory _$PaymentSessionModelCopyWith(_PaymentSessionModel value,
          $Res Function(_PaymentSessionModel) _then) =
      __$PaymentSessionModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "paymentId") String? paymentId,
      @JsonKey(name: "paymentUrl") String? paymentUrl,
      @JsonKey(name: "telrOrderRef") String? telrOrderRef,
      @JsonKey(name: "amount") String? amount,
      @JsonKey(name: "currency") String? currency});
}

/// @nodoc
class __$PaymentSessionModelCopyWithImpl<$Res>
    implements _$PaymentSessionModelCopyWith<$Res> {
  __$PaymentSessionModelCopyWithImpl(this._self, this._then);

  final _PaymentSessionModel _self;
  final $Res Function(_PaymentSessionModel) _then;

  /// Create a copy of PaymentSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = freezed,
    Object? paymentUrl = freezed,
    Object? telrOrderRef = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
  }) {
    return _then(_PaymentSessionModel(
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
              as String?,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
