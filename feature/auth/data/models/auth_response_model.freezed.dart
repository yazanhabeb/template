// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  Meta? get meta;
  @JsonKey(name: "data")
  Data? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of AuthResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthResponseModelCopyWith<AuthResponseModel> get copyWith =>
      _$AuthResponseModelCopyWithImpl<AuthResponseModel>(
          this as AuthResponseModel, _$identity);

  /// Serializes this AuthResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthResponseModel &&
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
    return 'AuthResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $AuthResponseModelCopyWith<$Res> {
  factory $AuthResponseModelCopyWith(
          AuthResponseModel value, $Res Function(AuthResponseModel) _then) =
      _$AuthResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") Data? data,
      @JsonKey(name: "errors") dynamic errors});

  $MetaCopyWith<$Res>? get meta;
  $DataCopyWith<$Res>? get data;
}

/// @nodoc
class _$AuthResponseModelCopyWithImpl<$Res>
    implements $AuthResponseModelCopyWith<$Res> {
  _$AuthResponseModelCopyWithImpl(this._self, this._then);

  final AuthResponseModel _self;
  final $Res Function(AuthResponseModel) _then;

  /// Create a copy of AuthResponseModel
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
              as Data?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of AuthResponseModel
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

  /// Create a copy of AuthResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $DataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AuthResponseModel].
extension AuthResponseModelPatterns on AuthResponseModel {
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
    TResult Function(_AuthResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthResponseModel() when $default != null:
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
    TResult Function(_AuthResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthResponseModel():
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
    TResult? Function(_AuthResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthResponseModel() when $default != null:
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
            @JsonKey(name: "data") Data? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthResponseModel() when $default != null:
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
            @JsonKey(name: "data") Data? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthResponseModel():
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
            @JsonKey(name: "data") Data? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AuthResponseModel extends AuthResponseModel {
  const _AuthResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") this.data,
      @JsonKey(name: "errors") this.errors})
      : super._();
  factory _AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);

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
  final Data? data;
  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of AuthResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuthResponseModelCopyWith<_AuthResponseModel> get copyWith =>
      __$AuthResponseModelCopyWithImpl<_AuthResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AuthResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuthResponseModel &&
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
    return 'AuthResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$AuthResponseModelCopyWith<$Res>
    implements $AuthResponseModelCopyWith<$Res> {
  factory _$AuthResponseModelCopyWith(
          _AuthResponseModel value, $Res Function(_AuthResponseModel) _then) =
      __$AuthResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") Data? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $MetaCopyWith<$Res>? get meta;
  @override
  $DataCopyWith<$Res>? get data;
}

/// @nodoc
class __$AuthResponseModelCopyWithImpl<$Res>
    implements _$AuthResponseModelCopyWith<$Res> {
  __$AuthResponseModelCopyWithImpl(this._self, this._then);

  final _AuthResponseModel _self;
  final $Res Function(_AuthResponseModel) _then;

  /// Create a copy of AuthResponseModel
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
    return _then(_AuthResponseModel(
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
              as Data?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of AuthResponseModel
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

  /// Create a copy of AuthResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $DataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
mixin _$Data {
  @JsonKey(fromJson: _userFromJson)
  UserModel? get user;
  @JsonKey(name: "token")
  Token? get token;
  @JsonKey(name: "exist")
  bool? get exist;
  @JsonKey(name: "isLogin")
  bool? get isLogin;
  @JsonKey(name: "registrationOptions")
  RegistrationOptions? get registrationOptions;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DataCopyWith<Data> get copyWith =>
      _$DataCopyWithImpl<Data>(this as Data, _$identity);

  /// Serializes this Data to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Data &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.exist, exist) || other.exist == exist) &&
            (identical(other.isLogin, isLogin) || other.isLogin == isLogin) &&
            (identical(other.registrationOptions, registrationOptions) ||
                other.registrationOptions == registrationOptions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, user, token, exist, isLogin, registrationOptions);

  @override
  String toString() {
    return 'Data(user: $user, token: $token, exist: $exist, isLogin: $isLogin, registrationOptions: $registrationOptions)';
  }
}

/// @nodoc
abstract mixin class $DataCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) _then) =
      _$DataCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(fromJson: _userFromJson) UserModel? user,
      @JsonKey(name: "token") Token? token,
      @JsonKey(name: "exist") bool? exist,
      @JsonKey(name: "isLogin") bool? isLogin,
      @JsonKey(name: "registrationOptions")
      RegistrationOptions? registrationOptions});

  $UserModelCopyWith<$Res>? get user;
  $TokenCopyWith<$Res>? get token;
  $RegistrationOptionsCopyWith<$Res>? get registrationOptions;
}

/// @nodoc
class _$DataCopyWithImpl<$Res> implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._self, this._then);

  final Data _self;
  final $Res Function(Data) _then;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? token = freezed,
    Object? exist = freezed,
    Object? isLogin = freezed,
    Object? registrationOptions = freezed,
  }) {
    return _then(_self.copyWith(
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as Token?,
      exist: freezed == exist
          ? _self.exist
          : exist // ignore: cast_nullable_to_non_nullable
              as bool?,
      isLogin: freezed == isLogin
          ? _self.isLogin
          : isLogin // ignore: cast_nullable_to_non_nullable
              as bool?,
      registrationOptions: freezed == registrationOptions
          ? _self.registrationOptions
          : registrationOptions // ignore: cast_nullable_to_non_nullable
              as RegistrationOptions?,
    ));
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenCopyWith<$Res>? get token {
    if (_self.token == null) {
      return null;
    }

    return $TokenCopyWith<$Res>(_self.token!, (value) {
      return _then(_self.copyWith(token: value));
    });
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RegistrationOptionsCopyWith<$Res>? get registrationOptions {
    if (_self.registrationOptions == null) {
      return null;
    }

    return $RegistrationOptionsCopyWith<$Res>(_self.registrationOptions!,
        (value) {
      return _then(_self.copyWith(registrationOptions: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Data].
extension DataPatterns on Data {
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
    TResult Function(_Data value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Data() when $default != null:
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
    TResult Function(_Data value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Data():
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
    TResult? Function(_Data value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Data() when $default != null:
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
            @JsonKey(fromJson: _userFromJson) UserModel? user,
            @JsonKey(name: "token") Token? token,
            @JsonKey(name: "exist") bool? exist,
            @JsonKey(name: "isLogin") bool? isLogin,
            @JsonKey(name: "registrationOptions")
            RegistrationOptions? registrationOptions)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Data() when $default != null:
        return $default(_that.user, _that.token, _that.exist, _that.isLogin,
            _that.registrationOptions);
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
            @JsonKey(fromJson: _userFromJson) UserModel? user,
            @JsonKey(name: "token") Token? token,
            @JsonKey(name: "exist") bool? exist,
            @JsonKey(name: "isLogin") bool? isLogin,
            @JsonKey(name: "registrationOptions")
            RegistrationOptions? registrationOptions)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Data():
        return $default(_that.user, _that.token, _that.exist, _that.isLogin,
            _that.registrationOptions);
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
            @JsonKey(fromJson: _userFromJson) UserModel? user,
            @JsonKey(name: "token") Token? token,
            @JsonKey(name: "exist") bool? exist,
            @JsonKey(name: "isLogin") bool? isLogin,
            @JsonKey(name: "registrationOptions")
            RegistrationOptions? registrationOptions)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Data() when $default != null:
        return $default(_that.user, _that.token, _that.exist, _that.isLogin,
            _that.registrationOptions);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Data implements Data {
  const _Data(
      {@JsonKey(fromJson: _userFromJson) this.user,
      @JsonKey(name: "token") this.token,
      @JsonKey(name: "exist") this.exist,
      @JsonKey(name: "isLogin") this.isLogin,
      @JsonKey(name: "registrationOptions") this.registrationOptions});
  factory _Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  @override
  @JsonKey(fromJson: _userFromJson)
  final UserModel? user;
  @override
  @JsonKey(name: "token")
  final Token? token;
  @override
  @JsonKey(name: "exist")
  final bool? exist;
  @override
  @JsonKey(name: "isLogin")
  final bool? isLogin;
  @override
  @JsonKey(name: "registrationOptions")
  final RegistrationOptions? registrationOptions;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DataCopyWith<_Data> get copyWith =>
      __$DataCopyWithImpl<_Data>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Data &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.exist, exist) || other.exist == exist) &&
            (identical(other.isLogin, isLogin) || other.isLogin == isLogin) &&
            (identical(other.registrationOptions, registrationOptions) ||
                other.registrationOptions == registrationOptions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, user, token, exist, isLogin, registrationOptions);

  @override
  String toString() {
    return 'Data(user: $user, token: $token, exist: $exist, isLogin: $isLogin, registrationOptions: $registrationOptions)';
  }
}

/// @nodoc
abstract mixin class _$DataCopyWith<$Res> implements $DataCopyWith<$Res> {
  factory _$DataCopyWith(_Data value, $Res Function(_Data) _then) =
      __$DataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: _userFromJson) UserModel? user,
      @JsonKey(name: "token") Token? token,
      @JsonKey(name: "exist") bool? exist,
      @JsonKey(name: "isLogin") bool? isLogin,
      @JsonKey(name: "registrationOptions")
      RegistrationOptions? registrationOptions});

  @override
  $UserModelCopyWith<$Res>? get user;
  @override
  $TokenCopyWith<$Res>? get token;
  @override
  $RegistrationOptionsCopyWith<$Res>? get registrationOptions;
}

/// @nodoc
class __$DataCopyWithImpl<$Res> implements _$DataCopyWith<$Res> {
  __$DataCopyWithImpl(this._self, this._then);

  final _Data _self;
  final $Res Function(_Data) _then;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = freezed,
    Object? token = freezed,
    Object? exist = freezed,
    Object? isLogin = freezed,
    Object? registrationOptions = freezed,
  }) {
    return _then(_Data(
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as Token?,
      exist: freezed == exist
          ? _self.exist
          : exist // ignore: cast_nullable_to_non_nullable
              as bool?,
      isLogin: freezed == isLogin
          ? _self.isLogin
          : isLogin // ignore: cast_nullable_to_non_nullable
              as bool?,
      registrationOptions: freezed == registrationOptions
          ? _self.registrationOptions
          : registrationOptions // ignore: cast_nullable_to_non_nullable
              as RegistrationOptions?,
    ));
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenCopyWith<$Res>? get token {
    if (_self.token == null) {
      return null;
    }

    return $TokenCopyWith<$Res>(_self.token!, (value) {
      return _then(_self.copyWith(token: value));
    });
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RegistrationOptionsCopyWith<$Res>? get registrationOptions {
    if (_self.registrationOptions == null) {
      return null;
    }

    return $RegistrationOptionsCopyWith<$Res>(_self.registrationOptions!,
        (value) {
      return _then(_self.copyWith(registrationOptions: value));
    });
  }
}

/// @nodoc
mixin _$Token {
  @JsonKey(name: "accessToken")
  String? get accessToken;
  @JsonKey(name: "refreshToken")
  String? get refreshToken;
  @JsonKey(name: "iss")
  String? get iss;
  @JsonKey(name: "iat")
  int? get iat;
  @JsonKey(name: "exp")
  int? get exp;
  @JsonKey(name: "nbf")
  int? get nbf;

  /// Create a copy of Token
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TokenCopyWith<Token> get copyWith =>
      _$TokenCopyWithImpl<Token>(this as Token, _$identity);

  /// Serializes this Token to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Token &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.iss, iss) || other.iss == iss) &&
            (identical(other.iat, iat) || other.iat == iat) &&
            (identical(other.exp, exp) || other.exp == exp) &&
            (identical(other.nbf, nbf) || other.nbf == nbf));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, iss, iat, exp, nbf);

  @override
  String toString() {
    return 'Token(accessToken: $accessToken, refreshToken: $refreshToken, iss: $iss, iat: $iat, exp: $exp, nbf: $nbf)';
  }
}

/// @nodoc
abstract mixin class $TokenCopyWith<$Res> {
  factory $TokenCopyWith(Token value, $Res Function(Token) _then) =
      _$TokenCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "accessToken") String? accessToken,
      @JsonKey(name: "refreshToken") String? refreshToken,
      @JsonKey(name: "iss") String? iss,
      @JsonKey(name: "iat") int? iat,
      @JsonKey(name: "exp") int? exp,
      @JsonKey(name: "nbf") int? nbf});
}

/// @nodoc
class _$TokenCopyWithImpl<$Res> implements $TokenCopyWith<$Res> {
  _$TokenCopyWithImpl(this._self, this._then);

  final Token _self;
  final $Res Function(Token) _then;

  /// Create a copy of Token
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
    Object? iss = freezed,
    Object? iat = freezed,
    Object? exp = freezed,
    Object? nbf = freezed,
  }) {
    return _then(_self.copyWith(
      accessToken: freezed == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      iss: freezed == iss
          ? _self.iss
          : iss // ignore: cast_nullable_to_non_nullable
              as String?,
      iat: freezed == iat
          ? _self.iat
          : iat // ignore: cast_nullable_to_non_nullable
              as int?,
      exp: freezed == exp
          ? _self.exp
          : exp // ignore: cast_nullable_to_non_nullable
              as int?,
      nbf: freezed == nbf
          ? _self.nbf
          : nbf // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Token].
extension TokenPatterns on Token {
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
    TResult Function(_Token value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Token() when $default != null:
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
    TResult Function(_Token value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Token():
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
    TResult? Function(_Token value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Token() when $default != null:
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
            @JsonKey(name: "accessToken") String? accessToken,
            @JsonKey(name: "refreshToken") String? refreshToken,
            @JsonKey(name: "iss") String? iss,
            @JsonKey(name: "iat") int? iat,
            @JsonKey(name: "exp") int? exp,
            @JsonKey(name: "nbf") int? nbf)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Token() when $default != null:
        return $default(_that.accessToken, _that.refreshToken, _that.iss,
            _that.iat, _that.exp, _that.nbf);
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
            @JsonKey(name: "accessToken") String? accessToken,
            @JsonKey(name: "refreshToken") String? refreshToken,
            @JsonKey(name: "iss") String? iss,
            @JsonKey(name: "iat") int? iat,
            @JsonKey(name: "exp") int? exp,
            @JsonKey(name: "nbf") int? nbf)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Token():
        return $default(_that.accessToken, _that.refreshToken, _that.iss,
            _that.iat, _that.exp, _that.nbf);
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
            @JsonKey(name: "accessToken") String? accessToken,
            @JsonKey(name: "refreshToken") String? refreshToken,
            @JsonKey(name: "iss") String? iss,
            @JsonKey(name: "iat") int? iat,
            @JsonKey(name: "exp") int? exp,
            @JsonKey(name: "nbf") int? nbf)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Token() when $default != null:
        return $default(_that.accessToken, _that.refreshToken, _that.iss,
            _that.iat, _that.exp, _that.nbf);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Token implements Token {
  const _Token(
      {@JsonKey(name: "accessToken") this.accessToken,
      @JsonKey(name: "refreshToken") this.refreshToken,
      @JsonKey(name: "iss") this.iss,
      @JsonKey(name: "iat") this.iat,
      @JsonKey(name: "exp") this.exp,
      @JsonKey(name: "nbf") this.nbf});
  factory _Token.fromJson(Map<String, dynamic> json) => _$TokenFromJson(json);

  @override
  @JsonKey(name: "accessToken")
  final String? accessToken;
  @override
  @JsonKey(name: "refreshToken")
  final String? refreshToken;
  @override
  @JsonKey(name: "iss")
  final String? iss;
  @override
  @JsonKey(name: "iat")
  final int? iat;
  @override
  @JsonKey(name: "exp")
  final int? exp;
  @override
  @JsonKey(name: "nbf")
  final int? nbf;

  /// Create a copy of Token
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TokenCopyWith<_Token> get copyWith =>
      __$TokenCopyWithImpl<_Token>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TokenToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Token &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.iss, iss) || other.iss == iss) &&
            (identical(other.iat, iat) || other.iat == iat) &&
            (identical(other.exp, exp) || other.exp == exp) &&
            (identical(other.nbf, nbf) || other.nbf == nbf));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, iss, iat, exp, nbf);

  @override
  String toString() {
    return 'Token(accessToken: $accessToken, refreshToken: $refreshToken, iss: $iss, iat: $iat, exp: $exp, nbf: $nbf)';
  }
}

/// @nodoc
abstract mixin class _$TokenCopyWith<$Res> implements $TokenCopyWith<$Res> {
  factory _$TokenCopyWith(_Token value, $Res Function(_Token) _then) =
      __$TokenCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "accessToken") String? accessToken,
      @JsonKey(name: "refreshToken") String? refreshToken,
      @JsonKey(name: "iss") String? iss,
      @JsonKey(name: "iat") int? iat,
      @JsonKey(name: "exp") int? exp,
      @JsonKey(name: "nbf") int? nbf});
}

/// @nodoc
class __$TokenCopyWithImpl<$Res> implements _$TokenCopyWith<$Res> {
  __$TokenCopyWithImpl(this._self, this._then);

  final _Token _self;
  final $Res Function(_Token) _then;

  /// Create a copy of Token
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
    Object? iss = freezed,
    Object? iat = freezed,
    Object? exp = freezed,
    Object? nbf = freezed,
  }) {
    return _then(_Token(
      accessToken: freezed == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      iss: freezed == iss
          ? _self.iss
          : iss // ignore: cast_nullable_to_non_nullable
              as String?,
      iat: freezed == iat
          ? _self.iat
          : iat // ignore: cast_nullable_to_non_nullable
              as int?,
      exp: freezed == exp
          ? _self.exp
          : exp // ignore: cast_nullable_to_non_nullable
              as int?,
      nbf: freezed == nbf
          ? _self.nbf
          : nbf // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
mixin _$UserModel {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "name")
  String? get name;
  @JsonKey(name: "email")
  String? get email;
  @JsonKey(name: "phone")
  dynamic get phone;
  @JsonKey(name: "icon")
  dynamic get icon;
  @JsonKey(name: "active")
  bool? get active;
  @JsonKey(name: "deviceName")
  dynamic get deviceName;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "updatedAt")
  DateTime? get updatedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<UserModel> get copyWith =>
      _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other.phone, phone) &&
            const DeepCollectionEquality().equals(other.icon, icon) &&
            (identical(other.active, active) || other.active == active) &&
            const DeepCollectionEquality()
                .equals(other.deviceName, deviceName) &&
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
      name,
      email,
      const DeepCollectionEquality().hash(phone),
      const DeepCollectionEquality().hash(icon),
      active,
      const DeepCollectionEquality().hash(deviceName),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, phone: $phone, icon: $icon, active: $active, deviceName: $deviceName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) =
      _$UserModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "icon") dynamic icon,
      @JsonKey(name: "active") bool? active,
      @JsonKey(name: "deviceName") dynamic deviceName,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res> implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? icon = freezed,
    Object? active = freezed,
    Object? deviceName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as dynamic,
      active: freezed == active
          ? _self.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      deviceName: freezed == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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
    TResult Function(_UserModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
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
    TResult Function(_UserModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel():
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
    TResult? Function(_UserModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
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
            @JsonKey(name: "email") String? email,
            @JsonKey(name: "phone") dynamic phone,
            @JsonKey(name: "icon") dynamic icon,
            @JsonKey(name: "active") bool? active,
            @JsonKey(name: "deviceName") dynamic deviceName,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.email,
            _that.phone,
            _that.icon,
            _that.active,
            _that.deviceName,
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
            @JsonKey(name: "name") String? name,
            @JsonKey(name: "email") String? email,
            @JsonKey(name: "phone") dynamic phone,
            @JsonKey(name: "icon") dynamic icon,
            @JsonKey(name: "active") bool? active,
            @JsonKey(name: "deviceName") dynamic deviceName,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel():
        return $default(
            _that.id,
            _that.name,
            _that.email,
            _that.phone,
            _that.icon,
            _that.active,
            _that.deviceName,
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
            @JsonKey(name: "name") String? name,
            @JsonKey(name: "email") String? email,
            @JsonKey(name: "phone") dynamic phone,
            @JsonKey(name: "icon") dynamic icon,
            @JsonKey(name: "active") bool? active,
            @JsonKey(name: "deviceName") dynamic deviceName,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.email,
            _that.phone,
            _that.icon,
            _that.active,
            _that.deviceName,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserModel implements UserModel {
  const _UserModel(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "name") this.name,
      @JsonKey(name: "email") this.email,
      @JsonKey(name: "phone") this.phone,
      @JsonKey(name: "icon") this.icon,
      @JsonKey(name: "active") this.active,
      @JsonKey(name: "deviceName") this.deviceName,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "updatedAt") this.updatedAt});
  factory _UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "name")
  final String? name;
  @override
  @JsonKey(name: "email")
  final String? email;
  @override
  @JsonKey(name: "phone")
  final dynamic phone;
  @override
  @JsonKey(name: "icon")
  final dynamic icon;
  @override
  @JsonKey(name: "active")
  final bool? active;
  @override
  @JsonKey(name: "deviceName")
  final dynamic deviceName;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updatedAt")
  final DateTime? updatedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserModelCopyWith<_UserModel> get copyWith =>
      __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other.phone, phone) &&
            const DeepCollectionEquality().equals(other.icon, icon) &&
            (identical(other.active, active) || other.active == active) &&
            const DeepCollectionEquality()
                .equals(other.deviceName, deviceName) &&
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
      name,
      email,
      const DeepCollectionEquality().hash(phone),
      const DeepCollectionEquality().hash(icon),
      active,
      const DeepCollectionEquality().hash(deviceName),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, phone: $phone, icon: $icon, active: $active, deviceName: $deviceName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(
          _UserModel value, $Res Function(_UserModel) _then) =
      __$UserModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "email") String? email,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "icon") dynamic icon,
      @JsonKey(name: "active") bool? active,
      @JsonKey(name: "deviceName") dynamic deviceName,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});
}

/// @nodoc
class __$UserModelCopyWithImpl<$Res> implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? icon = freezed,
    Object? active = freezed,
    Object? deviceName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_UserModel(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as dynamic,
      active: freezed == active
          ? _self.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      deviceName: freezed == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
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
mixin _$RegistrationOptions {
  @JsonKey(name: "challenge")
  String? get challenge;
  @JsonKey(name: "rp")
  Rp? get rp;
  @JsonKey(name: "user")
  User? get user;
  @JsonKey(name: "pubKeyCredParams")
  List<PubKeyCredParam>? get pubKeyCredParams;
  @JsonKey(name: "timeout")
  int? get timeout;
  @JsonKey(name: "attestation")
  String? get attestation;
  @JsonKey(name: "authenticatorSelection")
  AuthenticatorSelection? get authenticatorSelection;

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RegistrationOptionsCopyWith<RegistrationOptions> get copyWith =>
      _$RegistrationOptionsCopyWithImpl<RegistrationOptions>(
          this as RegistrationOptions, _$identity);

  /// Serializes this RegistrationOptions to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RegistrationOptions &&
            (identical(other.challenge, challenge) ||
                other.challenge == challenge) &&
            (identical(other.rp, rp) || other.rp == rp) &&
            (identical(other.user, user) || other.user == user) &&
            const DeepCollectionEquality()
                .equals(other.pubKeyCredParams, pubKeyCredParams) &&
            (identical(other.timeout, timeout) || other.timeout == timeout) &&
            (identical(other.attestation, attestation) ||
                other.attestation == attestation) &&
            (identical(other.authenticatorSelection, authenticatorSelection) ||
                other.authenticatorSelection == authenticatorSelection));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      challenge,
      rp,
      user,
      const DeepCollectionEquality().hash(pubKeyCredParams),
      timeout,
      attestation,
      authenticatorSelection);

  @override
  String toString() {
    return 'RegistrationOptions(challenge: $challenge, rp: $rp, user: $user, pubKeyCredParams: $pubKeyCredParams, timeout: $timeout, attestation: $attestation, authenticatorSelection: $authenticatorSelection)';
  }
}

/// @nodoc
abstract mixin class $RegistrationOptionsCopyWith<$Res> {
  factory $RegistrationOptionsCopyWith(
          RegistrationOptions value, $Res Function(RegistrationOptions) _then) =
      _$RegistrationOptionsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "challenge") String? challenge,
      @JsonKey(name: "rp") Rp? rp,
      @JsonKey(name: "user") User? user,
      @JsonKey(name: "pubKeyCredParams")
      List<PubKeyCredParam>? pubKeyCredParams,
      @JsonKey(name: "timeout") int? timeout,
      @JsonKey(name: "attestation") String? attestation,
      @JsonKey(name: "authenticatorSelection")
      AuthenticatorSelection? authenticatorSelection});

  $RpCopyWith<$Res>? get rp;
  $UserCopyWith<$Res>? get user;
  $AuthenticatorSelectionCopyWith<$Res>? get authenticatorSelection;
}

/// @nodoc
class _$RegistrationOptionsCopyWithImpl<$Res>
    implements $RegistrationOptionsCopyWith<$Res> {
  _$RegistrationOptionsCopyWithImpl(this._self, this._then);

  final RegistrationOptions _self;
  final $Res Function(RegistrationOptions) _then;

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challenge = freezed,
    Object? rp = freezed,
    Object? user = freezed,
    Object? pubKeyCredParams = freezed,
    Object? timeout = freezed,
    Object? attestation = freezed,
    Object? authenticatorSelection = freezed,
  }) {
    return _then(_self.copyWith(
      challenge: freezed == challenge
          ? _self.challenge
          : challenge // ignore: cast_nullable_to_non_nullable
              as String?,
      rp: freezed == rp
          ? _self.rp
          : rp // ignore: cast_nullable_to_non_nullable
              as Rp?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      pubKeyCredParams: freezed == pubKeyCredParams
          ? _self.pubKeyCredParams
          : pubKeyCredParams // ignore: cast_nullable_to_non_nullable
              as List<PubKeyCredParam>?,
      timeout: freezed == timeout
          ? _self.timeout
          : timeout // ignore: cast_nullable_to_non_nullable
              as int?,
      attestation: freezed == attestation
          ? _self.attestation
          : attestation // ignore: cast_nullable_to_non_nullable
              as String?,
      authenticatorSelection: freezed == authenticatorSelection
          ? _self.authenticatorSelection
          : authenticatorSelection // ignore: cast_nullable_to_non_nullable
              as AuthenticatorSelection?,
    ));
  }

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RpCopyWith<$Res>? get rp {
    if (_self.rp == null) {
      return null;
    }

    return $RpCopyWith<$Res>(_self.rp!, (value) {
      return _then(_self.copyWith(rp: value));
    });
  }

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthenticatorSelectionCopyWith<$Res>? get authenticatorSelection {
    if (_self.authenticatorSelection == null) {
      return null;
    }

    return $AuthenticatorSelectionCopyWith<$Res>(_self.authenticatorSelection!,
        (value) {
      return _then(_self.copyWith(authenticatorSelection: value));
    });
  }
}

/// Adds pattern-matching-related methods to [RegistrationOptions].
extension RegistrationOptionsPatterns on RegistrationOptions {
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
    TResult Function(_RegistrationOptions value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RegistrationOptions() when $default != null:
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
    TResult Function(_RegistrationOptions value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RegistrationOptions():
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
    TResult? Function(_RegistrationOptions value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RegistrationOptions() when $default != null:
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
            @JsonKey(name: "challenge") String? challenge,
            @JsonKey(name: "rp") Rp? rp,
            @JsonKey(name: "user") User? user,
            @JsonKey(name: "pubKeyCredParams")
            List<PubKeyCredParam>? pubKeyCredParams,
            @JsonKey(name: "timeout") int? timeout,
            @JsonKey(name: "attestation") String? attestation,
            @JsonKey(name: "authenticatorSelection")
            AuthenticatorSelection? authenticatorSelection)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RegistrationOptions() when $default != null:
        return $default(
            _that.challenge,
            _that.rp,
            _that.user,
            _that.pubKeyCredParams,
            _that.timeout,
            _that.attestation,
            _that.authenticatorSelection);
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
            @JsonKey(name: "challenge") String? challenge,
            @JsonKey(name: "rp") Rp? rp,
            @JsonKey(name: "user") User? user,
            @JsonKey(name: "pubKeyCredParams")
            List<PubKeyCredParam>? pubKeyCredParams,
            @JsonKey(name: "timeout") int? timeout,
            @JsonKey(name: "attestation") String? attestation,
            @JsonKey(name: "authenticatorSelection")
            AuthenticatorSelection? authenticatorSelection)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RegistrationOptions():
        return $default(
            _that.challenge,
            _that.rp,
            _that.user,
            _that.pubKeyCredParams,
            _that.timeout,
            _that.attestation,
            _that.authenticatorSelection);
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
            @JsonKey(name: "challenge") String? challenge,
            @JsonKey(name: "rp") Rp? rp,
            @JsonKey(name: "user") User? user,
            @JsonKey(name: "pubKeyCredParams")
            List<PubKeyCredParam>? pubKeyCredParams,
            @JsonKey(name: "timeout") int? timeout,
            @JsonKey(name: "attestation") String? attestation,
            @JsonKey(name: "authenticatorSelection")
            AuthenticatorSelection? authenticatorSelection)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RegistrationOptions() when $default != null:
        return $default(
            _that.challenge,
            _that.rp,
            _that.user,
            _that.pubKeyCredParams,
            _that.timeout,
            _that.attestation,
            _that.authenticatorSelection);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RegistrationOptions implements RegistrationOptions {
  const _RegistrationOptions(
      {@JsonKey(name: "challenge") this.challenge,
      @JsonKey(name: "rp") this.rp,
      @JsonKey(name: "user") this.user,
      @JsonKey(name: "pubKeyCredParams")
      final List<PubKeyCredParam>? pubKeyCredParams,
      @JsonKey(name: "timeout") this.timeout,
      @JsonKey(name: "attestation") this.attestation,
      @JsonKey(name: "authenticatorSelection") this.authenticatorSelection})
      : _pubKeyCredParams = pubKeyCredParams;
  factory _RegistrationOptions.fromJson(Map<String, dynamic> json) =>
      _$RegistrationOptionsFromJson(json);

  @override
  @JsonKey(name: "challenge")
  final String? challenge;
  @override
  @JsonKey(name: "rp")
  final Rp? rp;
  @override
  @JsonKey(name: "user")
  final User? user;
  final List<PubKeyCredParam>? _pubKeyCredParams;
  @override
  @JsonKey(name: "pubKeyCredParams")
  List<PubKeyCredParam>? get pubKeyCredParams {
    final value = _pubKeyCredParams;
    if (value == null) return null;
    if (_pubKeyCredParams is EqualUnmodifiableListView)
      return _pubKeyCredParams;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "timeout")
  final int? timeout;
  @override
  @JsonKey(name: "attestation")
  final String? attestation;
  @override
  @JsonKey(name: "authenticatorSelection")
  final AuthenticatorSelection? authenticatorSelection;

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RegistrationOptionsCopyWith<_RegistrationOptions> get copyWith =>
      __$RegistrationOptionsCopyWithImpl<_RegistrationOptions>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RegistrationOptionsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RegistrationOptions &&
            (identical(other.challenge, challenge) ||
                other.challenge == challenge) &&
            (identical(other.rp, rp) || other.rp == rp) &&
            (identical(other.user, user) || other.user == user) &&
            const DeepCollectionEquality()
                .equals(other._pubKeyCredParams, _pubKeyCredParams) &&
            (identical(other.timeout, timeout) || other.timeout == timeout) &&
            (identical(other.attestation, attestation) ||
                other.attestation == attestation) &&
            (identical(other.authenticatorSelection, authenticatorSelection) ||
                other.authenticatorSelection == authenticatorSelection));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      challenge,
      rp,
      user,
      const DeepCollectionEquality().hash(_pubKeyCredParams),
      timeout,
      attestation,
      authenticatorSelection);

  @override
  String toString() {
    return 'RegistrationOptions(challenge: $challenge, rp: $rp, user: $user, pubKeyCredParams: $pubKeyCredParams, timeout: $timeout, attestation: $attestation, authenticatorSelection: $authenticatorSelection)';
  }
}

/// @nodoc
abstract mixin class _$RegistrationOptionsCopyWith<$Res>
    implements $RegistrationOptionsCopyWith<$Res> {
  factory _$RegistrationOptionsCopyWith(_RegistrationOptions value,
          $Res Function(_RegistrationOptions) _then) =
      __$RegistrationOptionsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "challenge") String? challenge,
      @JsonKey(name: "rp") Rp? rp,
      @JsonKey(name: "user") User? user,
      @JsonKey(name: "pubKeyCredParams")
      List<PubKeyCredParam>? pubKeyCredParams,
      @JsonKey(name: "timeout") int? timeout,
      @JsonKey(name: "attestation") String? attestation,
      @JsonKey(name: "authenticatorSelection")
      AuthenticatorSelection? authenticatorSelection});

  @override
  $RpCopyWith<$Res>? get rp;
  @override
  $UserCopyWith<$Res>? get user;
  @override
  $AuthenticatorSelectionCopyWith<$Res>? get authenticatorSelection;
}

/// @nodoc
class __$RegistrationOptionsCopyWithImpl<$Res>
    implements _$RegistrationOptionsCopyWith<$Res> {
  __$RegistrationOptionsCopyWithImpl(this._self, this._then);

  final _RegistrationOptions _self;
  final $Res Function(_RegistrationOptions) _then;

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? challenge = freezed,
    Object? rp = freezed,
    Object? user = freezed,
    Object? pubKeyCredParams = freezed,
    Object? timeout = freezed,
    Object? attestation = freezed,
    Object? authenticatorSelection = freezed,
  }) {
    return _then(_RegistrationOptions(
      challenge: freezed == challenge
          ? _self.challenge
          : challenge // ignore: cast_nullable_to_non_nullable
              as String?,
      rp: freezed == rp
          ? _self.rp
          : rp // ignore: cast_nullable_to_non_nullable
              as Rp?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      pubKeyCredParams: freezed == pubKeyCredParams
          ? _self._pubKeyCredParams
          : pubKeyCredParams // ignore: cast_nullable_to_non_nullable
              as List<PubKeyCredParam>?,
      timeout: freezed == timeout
          ? _self.timeout
          : timeout // ignore: cast_nullable_to_non_nullable
              as int?,
      attestation: freezed == attestation
          ? _self.attestation
          : attestation // ignore: cast_nullable_to_non_nullable
              as String?,
      authenticatorSelection: freezed == authenticatorSelection
          ? _self.authenticatorSelection
          : authenticatorSelection // ignore: cast_nullable_to_non_nullable
              as AuthenticatorSelection?,
    ));
  }

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RpCopyWith<$Res>? get rp {
    if (_self.rp == null) {
      return null;
    }

    return $RpCopyWith<$Res>(_self.rp!, (value) {
      return _then(_self.copyWith(rp: value));
    });
  }

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }

  /// Create a copy of RegistrationOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthenticatorSelectionCopyWith<$Res>? get authenticatorSelection {
    if (_self.authenticatorSelection == null) {
      return null;
    }

    return $AuthenticatorSelectionCopyWith<$Res>(_self.authenticatorSelection!,
        (value) {
      return _then(_self.copyWith(authenticatorSelection: value));
    });
  }
}

/// @nodoc
mixin _$Rp {
  @JsonKey(name: "name")
  String? get name;
  @JsonKey(name: "id")
  String? get id;

  /// Create a copy of Rp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RpCopyWith<Rp> get copyWith => _$RpCopyWithImpl<Rp>(this as Rp, _$identity);

  /// Serializes this Rp to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Rp &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, id);

  @override
  String toString() {
    return 'Rp(name: $name, id: $id)';
  }
}

/// @nodoc
abstract mixin class $RpCopyWith<$Res> {
  factory $RpCopyWith(Rp value, $Res Function(Rp) _then) = _$RpCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "name") String? name, @JsonKey(name: "id") String? id});
}

/// @nodoc
class _$RpCopyWithImpl<$Res> implements $RpCopyWith<$Res> {
  _$RpCopyWithImpl(this._self, this._then);

  final Rp _self;
  final $Res Function(Rp) _then;

  /// Create a copy of Rp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? id = freezed,
  }) {
    return _then(_self.copyWith(
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Rp].
extension RpPatterns on Rp {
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
    TResult Function(_Rp value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Rp() when $default != null:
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
    TResult Function(_Rp value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Rp():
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
    TResult? Function(_Rp value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Rp() when $default != null:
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
    TResult Function(@JsonKey(name: "name") String? name,
            @JsonKey(name: "id") String? id)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Rp() when $default != null:
        return $default(_that.name, _that.id);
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
    TResult Function(@JsonKey(name: "name") String? name,
            @JsonKey(name: "id") String? id)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Rp():
        return $default(_that.name, _that.id);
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
    TResult? Function(@JsonKey(name: "name") String? name,
            @JsonKey(name: "id") String? id)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Rp() when $default != null:
        return $default(_that.name, _that.id);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Rp implements Rp {
  const _Rp({@JsonKey(name: "name") this.name, @JsonKey(name: "id") this.id});
  factory _Rp.fromJson(Map<String, dynamic> json) => _$RpFromJson(json);

  @override
  @JsonKey(name: "name")
  final String? name;
  @override
  @JsonKey(name: "id")
  final String? id;

  /// Create a copy of Rp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RpCopyWith<_Rp> get copyWith => __$RpCopyWithImpl<_Rp>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RpToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Rp &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, id);

  @override
  String toString() {
    return 'Rp(name: $name, id: $id)';
  }
}

/// @nodoc
abstract mixin class _$RpCopyWith<$Res> implements $RpCopyWith<$Res> {
  factory _$RpCopyWith(_Rp value, $Res Function(_Rp) _then) = __$RpCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "name") String? name, @JsonKey(name: "id") String? id});
}

/// @nodoc
class __$RpCopyWithImpl<$Res> implements _$RpCopyWith<$Res> {
  __$RpCopyWithImpl(this._self, this._then);

  final _Rp _self;
  final $Res Function(_Rp) _then;

  /// Create a copy of Rp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = freezed,
    Object? id = freezed,
  }) {
    return _then(_Rp(
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$User {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "name")
  String? get name;
  @JsonKey(name: "displayName")
  String? get displayName;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, displayName);

  @override
  String toString() {
    return 'User(id: $id, name: $name, displayName: $displayName)';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "displayName") String? displayName});
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? displayName = freezed,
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
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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
    TResult Function(_User value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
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
    TResult Function(_User value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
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
    TResult? Function(_User value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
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
            @JsonKey(name: "displayName") String? displayName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(_that.id, _that.name, _that.displayName);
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
            @JsonKey(name: "displayName") String? displayName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
        return $default(_that.id, _that.name, _that.displayName);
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
            @JsonKey(name: "displayName") String? displayName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(_that.id, _that.name, _that.displayName);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _User implements User {
  const _User(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "name") this.name,
      @JsonKey(name: "displayName") this.displayName});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "name")
  final String? name;
  @override
  @JsonKey(name: "displayName")
  final String? displayName;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCopyWith<_User> get copyWith =>
      __$UserCopyWithImpl<_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, displayName);

  @override
  String toString() {
    return 'User(id: $id, name: $name, displayName: $displayName)';
  }
}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) =
      __$UserCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "name") String? name,
      @JsonKey(name: "displayName") String? displayName});
}

/// @nodoc
class __$UserCopyWithImpl<$Res> implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? displayName = freezed,
  }) {
    return _then(_User(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$PubKeyCredParam {
  @JsonKey(name: "type")
  String? get type;
  @JsonKey(name: "alg")
  int? get alg;

  /// Create a copy of PubKeyCredParam
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PubKeyCredParamCopyWith<PubKeyCredParam> get copyWith =>
      _$PubKeyCredParamCopyWithImpl<PubKeyCredParam>(
          this as PubKeyCredParam, _$identity);

  /// Serializes this PubKeyCredParam to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PubKeyCredParam &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.alg, alg) || other.alg == alg));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, alg);

  @override
  String toString() {
    return 'PubKeyCredParam(type: $type, alg: $alg)';
  }
}

/// @nodoc
abstract mixin class $PubKeyCredParamCopyWith<$Res> {
  factory $PubKeyCredParamCopyWith(
          PubKeyCredParam value, $Res Function(PubKeyCredParam) _then) =
      _$PubKeyCredParamCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "type") String? type, @JsonKey(name: "alg") int? alg});
}

/// @nodoc
class _$PubKeyCredParamCopyWithImpl<$Res>
    implements $PubKeyCredParamCopyWith<$Res> {
  _$PubKeyCredParamCopyWithImpl(this._self, this._then);

  final PubKeyCredParam _self;
  final $Res Function(PubKeyCredParam) _then;

  /// Create a copy of PubKeyCredParam
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? alg = freezed,
  }) {
    return _then(_self.copyWith(
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      alg: freezed == alg
          ? _self.alg
          : alg // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PubKeyCredParam].
extension PubKeyCredParamPatterns on PubKeyCredParam {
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
    TResult Function(_PubKeyCredParam value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PubKeyCredParam() when $default != null:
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
    TResult Function(_PubKeyCredParam value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PubKeyCredParam():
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
    TResult? Function(_PubKeyCredParam value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PubKeyCredParam() when $default != null:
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
    TResult Function(@JsonKey(name: "type") String? type,
            @JsonKey(name: "alg") int? alg)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PubKeyCredParam() when $default != null:
        return $default(_that.type, _that.alg);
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
            @JsonKey(name: "type") String? type, @JsonKey(name: "alg") int? alg)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PubKeyCredParam():
        return $default(_that.type, _that.alg);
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
    TResult? Function(@JsonKey(name: "type") String? type,
            @JsonKey(name: "alg") int? alg)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PubKeyCredParam() when $default != null:
        return $default(_that.type, _that.alg);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PubKeyCredParam implements PubKeyCredParam {
  const _PubKeyCredParam(
      {@JsonKey(name: "type") this.type, @JsonKey(name: "alg") this.alg});
  factory _PubKeyCredParam.fromJson(Map<String, dynamic> json) =>
      _$PubKeyCredParamFromJson(json);

  @override
  @JsonKey(name: "type")
  final String? type;
  @override
  @JsonKey(name: "alg")
  final int? alg;

  /// Create a copy of PubKeyCredParam
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PubKeyCredParamCopyWith<_PubKeyCredParam> get copyWith =>
      __$PubKeyCredParamCopyWithImpl<_PubKeyCredParam>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PubKeyCredParamToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PubKeyCredParam &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.alg, alg) || other.alg == alg));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, alg);

  @override
  String toString() {
    return 'PubKeyCredParam(type: $type, alg: $alg)';
  }
}

/// @nodoc
abstract mixin class _$PubKeyCredParamCopyWith<$Res>
    implements $PubKeyCredParamCopyWith<$Res> {
  factory _$PubKeyCredParamCopyWith(
          _PubKeyCredParam value, $Res Function(_PubKeyCredParam) _then) =
      __$PubKeyCredParamCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "type") String? type, @JsonKey(name: "alg") int? alg});
}

/// @nodoc
class __$PubKeyCredParamCopyWithImpl<$Res>
    implements _$PubKeyCredParamCopyWith<$Res> {
  __$PubKeyCredParamCopyWithImpl(this._self, this._then);

  final _PubKeyCredParam _self;
  final $Res Function(_PubKeyCredParam) _then;

  /// Create a copy of PubKeyCredParam
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = freezed,
    Object? alg = freezed,
  }) {
    return _then(_PubKeyCredParam(
      type: freezed == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      alg: freezed == alg
          ? _self.alg
          : alg // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
mixin _$AuthenticatorSelection {
  @JsonKey(name: "authenticatorAttachment")
  String? get authenticatorAttachment;
  @JsonKey(name: "userVerification")
  String? get userVerification;

  /// Create a copy of AuthenticatorSelection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthenticatorSelectionCopyWith<AuthenticatorSelection> get copyWith =>
      _$AuthenticatorSelectionCopyWithImpl<AuthenticatorSelection>(
          this as AuthenticatorSelection, _$identity);

  /// Serializes this AuthenticatorSelection to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthenticatorSelection &&
            (identical(
                    other.authenticatorAttachment, authenticatorAttachment) ||
                other.authenticatorAttachment == authenticatorAttachment) &&
            (identical(other.userVerification, userVerification) ||
                other.userVerification == userVerification));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, authenticatorAttachment, userVerification);

  @override
  String toString() {
    return 'AuthenticatorSelection(authenticatorAttachment: $authenticatorAttachment, userVerification: $userVerification)';
  }
}

/// @nodoc
abstract mixin class $AuthenticatorSelectionCopyWith<$Res> {
  factory $AuthenticatorSelectionCopyWith(AuthenticatorSelection value,
          $Res Function(AuthenticatorSelection) _then) =
      _$AuthenticatorSelectionCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "authenticatorAttachment")
      String? authenticatorAttachment,
      @JsonKey(name: "userVerification") String? userVerification});
}

/// @nodoc
class _$AuthenticatorSelectionCopyWithImpl<$Res>
    implements $AuthenticatorSelectionCopyWith<$Res> {
  _$AuthenticatorSelectionCopyWithImpl(this._self, this._then);

  final AuthenticatorSelection _self;
  final $Res Function(AuthenticatorSelection) _then;

  /// Create a copy of AuthenticatorSelection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authenticatorAttachment = freezed,
    Object? userVerification = freezed,
  }) {
    return _then(_self.copyWith(
      authenticatorAttachment: freezed == authenticatorAttachment
          ? _self.authenticatorAttachment
          : authenticatorAttachment // ignore: cast_nullable_to_non_nullable
              as String?,
      userVerification: freezed == userVerification
          ? _self.userVerification
          : userVerification // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AuthenticatorSelection].
extension AuthenticatorSelectionPatterns on AuthenticatorSelection {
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
    TResult Function(_AuthenticatorSelection value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthenticatorSelection() when $default != null:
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
    TResult Function(_AuthenticatorSelection value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthenticatorSelection():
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
    TResult? Function(_AuthenticatorSelection value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthenticatorSelection() when $default != null:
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
            @JsonKey(name: "authenticatorAttachment")
            String? authenticatorAttachment,
            @JsonKey(name: "userVerification") String? userVerification)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthenticatorSelection() when $default != null:
        return $default(_that.authenticatorAttachment, _that.userVerification);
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
            @JsonKey(name: "authenticatorAttachment")
            String? authenticatorAttachment,
            @JsonKey(name: "userVerification") String? userVerification)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthenticatorSelection():
        return $default(_that.authenticatorAttachment, _that.userVerification);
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
            @JsonKey(name: "authenticatorAttachment")
            String? authenticatorAttachment,
            @JsonKey(name: "userVerification") String? userVerification)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthenticatorSelection() when $default != null:
        return $default(_that.authenticatorAttachment, _that.userVerification);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AuthenticatorSelection implements AuthenticatorSelection {
  const _AuthenticatorSelection(
      {@JsonKey(name: "authenticatorAttachment") this.authenticatorAttachment,
      @JsonKey(name: "userVerification") this.userVerification});
  factory _AuthenticatorSelection.fromJson(Map<String, dynamic> json) =>
      _$AuthenticatorSelectionFromJson(json);

  @override
  @JsonKey(name: "authenticatorAttachment")
  final String? authenticatorAttachment;
  @override
  @JsonKey(name: "userVerification")
  final String? userVerification;

  /// Create a copy of AuthenticatorSelection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuthenticatorSelectionCopyWith<_AuthenticatorSelection> get copyWith =>
      __$AuthenticatorSelectionCopyWithImpl<_AuthenticatorSelection>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AuthenticatorSelectionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuthenticatorSelection &&
            (identical(
                    other.authenticatorAttachment, authenticatorAttachment) ||
                other.authenticatorAttachment == authenticatorAttachment) &&
            (identical(other.userVerification, userVerification) ||
                other.userVerification == userVerification));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, authenticatorAttachment, userVerification);

  @override
  String toString() {
    return 'AuthenticatorSelection(authenticatorAttachment: $authenticatorAttachment, userVerification: $userVerification)';
  }
}

/// @nodoc
abstract mixin class _$AuthenticatorSelectionCopyWith<$Res>
    implements $AuthenticatorSelectionCopyWith<$Res> {
  factory _$AuthenticatorSelectionCopyWith(_AuthenticatorSelection value,
          $Res Function(_AuthenticatorSelection) _then) =
      __$AuthenticatorSelectionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "authenticatorAttachment")
      String? authenticatorAttachment,
      @JsonKey(name: "userVerification") String? userVerification});
}

/// @nodoc
class __$AuthenticatorSelectionCopyWithImpl<$Res>
    implements _$AuthenticatorSelectionCopyWith<$Res> {
  __$AuthenticatorSelectionCopyWithImpl(this._self, this._then);

  final _AuthenticatorSelection _self;
  final $Res Function(_AuthenticatorSelection) _then;

  /// Create a copy of AuthenticatorSelection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? authenticatorAttachment = freezed,
    Object? userVerification = freezed,
  }) {
    return _then(_AuthenticatorSelection(
      authenticatorAttachment: freezed == authenticatorAttachment
          ? _self.authenticatorAttachment
          : authenticatorAttachment // ignore: cast_nullable_to_non_nullable
              as String?,
      userVerification: freezed == userVerification
          ? _self.userVerification
          : userVerification // ignore: cast_nullable_to_non_nullable
              as String?,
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
