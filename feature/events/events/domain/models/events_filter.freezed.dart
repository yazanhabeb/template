// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventsFilter {
  String get page;
  String get size;
  String? get status;
  String? get search;
  String get withTotals;
  String? get startDateFrom;
  String? get startDateTo;

  /// Create a copy of EventsFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventsFilterCopyWith<EventsFilter> get copyWith =>
      _$EventsFilterCopyWithImpl<EventsFilter>(
          this as EventsFilter, _$identity);

  /// Serializes this EventsFilter to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventsFilter &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.withTotals, withTotals) ||
                other.withTotals == withTotals) &&
            (identical(other.startDateFrom, startDateFrom) ||
                other.startDateFrom == startDateFrom) &&
            (identical(other.startDateTo, startDateTo) ||
                other.startDateTo == startDateTo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, page, size, status, search,
      withTotals, startDateFrom, startDateTo);

  @override
  String toString() {
    return 'EventsFilter(page: $page, size: $size, status: $status, search: $search, withTotals: $withTotals, startDateFrom: $startDateFrom, startDateTo: $startDateTo)';
  }
}

/// @nodoc
abstract mixin class $EventsFilterCopyWith<$Res> {
  factory $EventsFilterCopyWith(
          EventsFilter value, $Res Function(EventsFilter) _then) =
      _$EventsFilterCopyWithImpl;
  @useResult
  $Res call(
      {String page,
      String size,
      String? status,
      String? search,
      String withTotals,
      String? startDateFrom,
      String? startDateTo});
}

/// @nodoc
class _$EventsFilterCopyWithImpl<$Res> implements $EventsFilterCopyWith<$Res> {
  _$EventsFilterCopyWithImpl(this._self, this._then);

  final EventsFilter _self;
  final $Res Function(EventsFilter) _then;

  /// Create a copy of EventsFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? size = null,
    Object? status = freezed,
    Object? search = freezed,
    Object? withTotals = null,
    Object? startDateFrom = freezed,
    Object? startDateTo = freezed,
  }) {
    return _then(_self.copyWith(
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _self.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      withTotals: null == withTotals
          ? _self.withTotals
          : withTotals // ignore: cast_nullable_to_non_nullable
              as String,
      startDateFrom: freezed == startDateFrom
          ? _self.startDateFrom
          : startDateFrom // ignore: cast_nullable_to_non_nullable
              as String?,
      startDateTo: freezed == startDateTo
          ? _self.startDateTo
          : startDateTo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EventsFilter].
extension EventsFilterPatterns on EventsFilter {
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
    TResult Function(_EventsFilter value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventsFilter() when $default != null:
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
    TResult Function(_EventsFilter value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventsFilter():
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
    TResult? Function(_EventsFilter value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventsFilter() when $default != null:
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
    TResult Function(String page, String size, String? status, String? search,
            String withTotals, String? startDateFrom, String? startDateTo)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventsFilter() when $default != null:
        return $default(_that.page, _that.size, _that.status, _that.search,
            _that.withTotals, _that.startDateFrom, _that.startDateTo);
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
    TResult Function(String page, String size, String? status, String? search,
            String withTotals, String? startDateFrom, String? startDateTo)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventsFilter():
        return $default(_that.page, _that.size, _that.status, _that.search,
            _that.withTotals, _that.startDateFrom, _that.startDateTo);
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
    TResult? Function(String page, String size, String? status, String? search,
            String withTotals, String? startDateFrom, String? startDateTo)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventsFilter() when $default != null:
        return $default(_that.page, _that.size, _that.status, _that.search,
            _that.withTotals, _that.startDateFrom, _that.startDateTo);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EventsFilter implements EventsFilter {
  const _EventsFilter(
      {this.page = '1',
      this.size = '10',
      this.status,
      this.search,
      this.withTotals = 'true',
      this.startDateFrom,
      this.startDateTo});
  factory _EventsFilter.fromJson(Map<String, dynamic> json) =>
      _$EventsFilterFromJson(json);

  @override
  @JsonKey()
  final String page;
  @override
  @JsonKey()
  final String size;
  @override
  final String? status;
  @override
  final String? search;
  @override
  @JsonKey()
  final String withTotals;
  @override
  final String? startDateFrom;
  @override
  final String? startDateTo;

  /// Create a copy of EventsFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventsFilterCopyWith<_EventsFilter> get copyWith =>
      __$EventsFilterCopyWithImpl<_EventsFilter>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventsFilterToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventsFilter &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.withTotals, withTotals) ||
                other.withTotals == withTotals) &&
            (identical(other.startDateFrom, startDateFrom) ||
                other.startDateFrom == startDateFrom) &&
            (identical(other.startDateTo, startDateTo) ||
                other.startDateTo == startDateTo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, page, size, status, search,
      withTotals, startDateFrom, startDateTo);

  @override
  String toString() {
    return 'EventsFilter(page: $page, size: $size, status: $status, search: $search, withTotals: $withTotals, startDateFrom: $startDateFrom, startDateTo: $startDateTo)';
  }
}

/// @nodoc
abstract mixin class _$EventsFilterCopyWith<$Res>
    implements $EventsFilterCopyWith<$Res> {
  factory _$EventsFilterCopyWith(
          _EventsFilter value, $Res Function(_EventsFilter) _then) =
      __$EventsFilterCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String page,
      String size,
      String? status,
      String? search,
      String withTotals,
      String? startDateFrom,
      String? startDateTo});
}

/// @nodoc
class __$EventsFilterCopyWithImpl<$Res>
    implements _$EventsFilterCopyWith<$Res> {
  __$EventsFilterCopyWithImpl(this._self, this._then);

  final _EventsFilter _self;
  final $Res Function(_EventsFilter) _then;

  /// Create a copy of EventsFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? size = null,
    Object? status = freezed,
    Object? search = freezed,
    Object? withTotals = null,
    Object? startDateFrom = freezed,
    Object? startDateTo = freezed,
  }) {
    return _then(_EventsFilter(
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _self.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      search: freezed == search
          ? _self.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      withTotals: null == withTotals
          ? _self.withTotals
          : withTotals // ignore: cast_nullable_to_non_nullable
              as String,
      startDateFrom: freezed == startDateFrom
          ? _self.startDateFrom
          : startDateFrom // ignore: cast_nullable_to_non_nullable
              as String?,
      startDateTo: freezed == startDateTo
          ? _self.startDateTo
          : startDateTo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
