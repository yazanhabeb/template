// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventResponseModel {
  @JsonKey(name: "success")
  bool? get success;
  @JsonKey(name: "code")
  int? get code;
  @JsonKey(name: "message")
  String? get message;
  @JsonKey(name: "meta")
  Meta? get meta;
  @JsonKey(name: "data")
  List<EventDatum>? get data;
  @JsonKey(name: "errors")
  dynamic get errors;

  /// Create a copy of EventResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventResponseModelCopyWith<EventResponseModel> get copyWith =>
      _$EventResponseModelCopyWithImpl<EventResponseModel>(
          this as EventResponseModel, _$identity);

  /// Serializes this EventResponseModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventResponseModel &&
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
    return 'EventResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class $EventResponseModelCopyWith<$Res> {
  factory $EventResponseModelCopyWith(
          EventResponseModel value, $Res Function(EventResponseModel) _then) =
      _$EventResponseModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") List<EventDatum>? data,
      @JsonKey(name: "errors") dynamic errors});

  $MetaCopyWith<$Res>? get meta;
}

/// @nodoc
class _$EventResponseModelCopyWithImpl<$Res>
    implements $EventResponseModelCopyWith<$Res> {
  _$EventResponseModelCopyWithImpl(this._self, this._then);

  final EventResponseModel _self;
  final $Res Function(EventResponseModel) _then;

  /// Create a copy of EventResponseModel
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
              as List<EventDatum>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of EventResponseModel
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

/// Adds pattern-matching-related methods to [EventResponseModel].
extension EventResponseModelPatterns on EventResponseModel {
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
    TResult Function(_EventResponseModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventResponseModel() when $default != null:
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
    TResult Function(_EventResponseModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventResponseModel():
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
    TResult? Function(_EventResponseModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventResponseModel() when $default != null:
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
            @JsonKey(name: "data") List<EventDatum>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventResponseModel() when $default != null:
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
            @JsonKey(name: "data") List<EventDatum>? data,
            @JsonKey(name: "errors") dynamic errors)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventResponseModel():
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
            @JsonKey(name: "data") List<EventDatum>? data,
            @JsonKey(name: "errors") dynamic errors)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventResponseModel() when $default != null:
        return $default(_that.success, _that.code, _that.message, _that.meta,
            _that.data, _that.errors);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EventResponseModel implements EventResponseModel {
  const _EventResponseModel(
      {@JsonKey(name: "success") this.success,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "message") this.message,
      @JsonKey(name: "meta") this.meta,
      @JsonKey(name: "data") final List<EventDatum>? data,
      @JsonKey(name: "errors") this.errors})
      : _data = data;
  factory _EventResponseModel.fromJson(Map<String, dynamic> json) =>
      _$EventResponseModelFromJson(json);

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
  final List<EventDatum>? _data;
  @override
  @JsonKey(name: "data")
  List<EventDatum>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "errors")
  final dynamic errors;

  /// Create a copy of EventResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventResponseModelCopyWith<_EventResponseModel> get copyWith =>
      __$EventResponseModelCopyWithImpl<_EventResponseModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventResponseModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventResponseModel &&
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
    return 'EventResponseModel(success: $success, code: $code, message: $message, meta: $meta, data: $data, errors: $errors)';
  }
}

/// @nodoc
abstract mixin class _$EventResponseModelCopyWith<$Res>
    implements $EventResponseModelCopyWith<$Res> {
  factory _$EventResponseModelCopyWith(
          _EventResponseModel value, $Res Function(_EventResponseModel) _then) =
      __$EventResponseModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "success") bool? success,
      @JsonKey(name: "code") int? code,
      @JsonKey(name: "message") String? message,
      @JsonKey(name: "meta") Meta? meta,
      @JsonKey(name: "data") List<EventDatum>? data,
      @JsonKey(name: "errors") dynamic errors});

  @override
  $MetaCopyWith<$Res>? get meta;
}

/// @nodoc
class __$EventResponseModelCopyWithImpl<$Res>
    implements _$EventResponseModelCopyWith<$Res> {
  __$EventResponseModelCopyWithImpl(this._self, this._then);

  final _EventResponseModel _self;
  final $Res Function(_EventResponseModel) _then;

  /// Create a copy of EventResponseModel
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
    return _then(_EventResponseModel(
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
              as List<EventDatum>?,
      errors: freezed == errors
          ? _self.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }

  /// Create a copy of EventResponseModel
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
mixin _$EventDatum {
  @JsonKey(name: "id")
  String? get id;
  @JsonKey(name: "eventName")
  String? get eventName;
  @JsonKey(name: "startDateTime")
  DateTime? get startDateTime;
  @JsonKey(name: "endDateTime")
  DateTime? get endDateTime;
  @JsonKey(name: "themeId")
  String? get themeId;
  @JsonKey(name: "backgroundImageUrl")
  dynamic get backgroundImageUrl;
  @JsonKey(name: "status")
  EventStatus? get status;
  @JsonKey(name: "createdAt")
  DateTime? get createdAt;
  @JsonKey(name: "totalGuests")
  int? get totalGuests;
  @JsonKey(name: "icon")
  dynamic get icon;
  @JsonKey(name: "totalMedia")
  int? get totalMedia;
  @JsonKey(name: "totals")
  Totals? get totals;
  @JsonKey(name: "logoUrl")
  String? get logoUrl;
  @JsonKey(name: "cameraSkinId")
  String? get cameraSkinId;
  @JsonKey(name: "filterPresetId")
  String? get filterPresetId;
  @JsonKey(name: "allowGalleryUpload")
  bool? get allowGalleryUpload;
  @JsonKey(name: "allowViewOthersMedia")
  bool? get allowViewOthersMedia;
  @JsonKey(name: "allowShortMessage")
  bool? get allowShortMessage;
  @JsonKey(name: "allowShortVideo")
  bool? get allowShortVideo;
  @JsonKey(name: "shortVideoDuration")
  int? get shortVideoDuration;
  @JsonKey(name: "requireHostApproval")
  bool? get requireHostApproval;
  @JsonKey(name: "autoDeleteAfterHours")
  int? get autoDeleteAfterHours;
  @JsonKey(name: "makeEventPublicAfterExpiry")
  bool? get makeEventPublicAfterExpiry;
  @JsonKey(name: "allowPrintedAlbum")
  bool? get allowPrintedAlbum;
  @JsonKey(name: "numberOfPrintedPhotos")
  int? get numberOfPrintedPhotos;
  @JsonKey(name: "allowGifts")
  bool? get allowGifts;
  @JsonKey(name: "location")
  String? get location;
  @JsonKey(name: "clientId")
  String? get clientId;
  @JsonKey(name: "client")
  UserModel? get client;
  @JsonKey(name: "updatedAt")
  DateTime? get updatedAt;

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventDatumCopyWith<EventDatum> get copyWith =>
      _$EventDatumCopyWithImpl<EventDatum>(this as EventDatum, _$identity);

  /// Serializes this EventDatum to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventDatum &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.themeId, themeId) || other.themeId == themeId) &&
            const DeepCollectionEquality()
                .equals(other.backgroundImageUrl, backgroundImageUrl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.totalGuests, totalGuests) ||
                other.totalGuests == totalGuests) &&
            const DeepCollectionEquality().equals(other.icon, icon) &&
            (identical(other.totalMedia, totalMedia) ||
                other.totalMedia == totalMedia) &&
            (identical(other.totals, totals) || other.totals == totals) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.cameraSkinId, cameraSkinId) ||
                other.cameraSkinId == cameraSkinId) &&
            (identical(other.filterPresetId, filterPresetId) ||
                other.filterPresetId == filterPresetId) &&
            (identical(other.allowGalleryUpload, allowGalleryUpload) ||
                other.allowGalleryUpload == allowGalleryUpload) &&
            (identical(other.allowViewOthersMedia, allowViewOthersMedia) ||
                other.allowViewOthersMedia == allowViewOthersMedia) &&
            (identical(other.allowShortMessage, allowShortMessage) ||
                other.allowShortMessage == allowShortMessage) &&
            (identical(other.allowShortVideo, allowShortVideo) ||
                other.allowShortVideo == allowShortVideo) &&
            (identical(other.shortVideoDuration, shortVideoDuration) ||
                other.shortVideoDuration == shortVideoDuration) &&
            (identical(other.requireHostApproval, requireHostApproval) ||
                other.requireHostApproval == requireHostApproval) &&
            (identical(other.autoDeleteAfterHours, autoDeleteAfterHours) ||
                other.autoDeleteAfterHours == autoDeleteAfterHours) &&
            (identical(other.makeEventPublicAfterExpiry,
                    makeEventPublicAfterExpiry) ||
                other.makeEventPublicAfterExpiry ==
                    makeEventPublicAfterExpiry) &&
            (identical(other.allowPrintedAlbum, allowPrintedAlbum) ||
                other.allowPrintedAlbum == allowPrintedAlbum) &&
            (identical(other.numberOfPrintedPhotos, numberOfPrintedPhotos) ||
                other.numberOfPrintedPhotos == numberOfPrintedPhotos) &&
            (identical(other.allowGifts, allowGifts) ||
                other.allowGifts == allowGifts) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.client, client) || other.client == client) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        eventName,
        startDateTime,
        endDateTime,
        themeId,
        const DeepCollectionEquality().hash(backgroundImageUrl),
        status,
        createdAt,
        totalGuests,
        const DeepCollectionEquality().hash(icon),
        totalMedia,
        totals,
        logoUrl,
        cameraSkinId,
        filterPresetId,
        allowGalleryUpload,
        allowViewOthersMedia,
        allowShortMessage,
        allowShortVideo,
        shortVideoDuration,
        requireHostApproval,
        autoDeleteAfterHours,
        makeEventPublicAfterExpiry,
        allowPrintedAlbum,
        numberOfPrintedPhotos,
        allowGifts,
        location,
        clientId,
        client,
        updatedAt
      ]);

  @override
  String toString() {
    return 'EventDatum(id: $id, eventName: $eventName, startDateTime: $startDateTime, endDateTime: $endDateTime, themeId: $themeId, backgroundImageUrl: $backgroundImageUrl, status: $status, createdAt: $createdAt, totalGuests: $totalGuests, icon: $icon, totalMedia: $totalMedia, totals: $totals, logoUrl: $logoUrl, cameraSkinId: $cameraSkinId, filterPresetId: $filterPresetId, allowGalleryUpload: $allowGalleryUpload, allowViewOthersMedia: $allowViewOthersMedia, allowShortMessage: $allowShortMessage, allowShortVideo: $allowShortVideo, shortVideoDuration: $shortVideoDuration, requireHostApproval: $requireHostApproval, autoDeleteAfterHours: $autoDeleteAfterHours, makeEventPublicAfterExpiry: $makeEventPublicAfterExpiry, allowPrintedAlbum: $allowPrintedAlbum, numberOfPrintedPhotos: $numberOfPrintedPhotos, allowGifts: $allowGifts, location: $location, clientId: $clientId, client: $client, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $EventDatumCopyWith<$Res> {
  factory $EventDatumCopyWith(
          EventDatum value, $Res Function(EventDatum) _then) =
      _$EventDatumCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "eventName") String? eventName,
      @JsonKey(name: "startDateTime") DateTime? startDateTime,
      @JsonKey(name: "endDateTime") DateTime? endDateTime,
      @JsonKey(name: "themeId") String? themeId,
      @JsonKey(name: "backgroundImageUrl") dynamic backgroundImageUrl,
      @JsonKey(name: "status") EventStatus? status,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "totalGuests") int? totalGuests,
      @JsonKey(name: "icon") dynamic icon,
      @JsonKey(name: "totalMedia") int? totalMedia,
      @JsonKey(name: "totals") Totals? totals,
      @JsonKey(name: "logoUrl") String? logoUrl,
      @JsonKey(name: "cameraSkinId") String? cameraSkinId,
      @JsonKey(name: "filterPresetId") String? filterPresetId,
      @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
      @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
      @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
      @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
      @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
      @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
      @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
      @JsonKey(name: "makeEventPublicAfterExpiry")
      bool? makeEventPublicAfterExpiry,
      @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
      @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
      @JsonKey(name: "allowGifts") bool? allowGifts,
      @JsonKey(name: "location") String? location,
      @JsonKey(name: "clientId") String? clientId,
      @JsonKey(name: "client") UserModel? client,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});

  $TotalsCopyWith<$Res>? get totals;
  $UserModelCopyWith<$Res>? get client;
}

/// @nodoc
class _$EventDatumCopyWithImpl<$Res> implements $EventDatumCopyWith<$Res> {
  _$EventDatumCopyWithImpl(this._self, this._then);

  final EventDatum _self;
  final $Res Function(EventDatum) _then;

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? eventName = freezed,
    Object? startDateTime = freezed,
    Object? endDateTime = freezed,
    Object? themeId = freezed,
    Object? backgroundImageUrl = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? totalGuests = freezed,
    Object? icon = freezed,
    Object? totalMedia = freezed,
    Object? totals = freezed,
    Object? logoUrl = freezed,
    Object? cameraSkinId = freezed,
    Object? filterPresetId = freezed,
    Object? allowGalleryUpload = freezed,
    Object? allowViewOthersMedia = freezed,
    Object? allowShortMessage = freezed,
    Object? allowShortVideo = freezed,
    Object? shortVideoDuration = freezed,
    Object? requireHostApproval = freezed,
    Object? autoDeleteAfterHours = freezed,
    Object? makeEventPublicAfterExpiry = freezed,
    Object? allowPrintedAlbum = freezed,
    Object? numberOfPrintedPhotos = freezed,
    Object? allowGifts = freezed,
    Object? location = freezed,
    Object? clientId = freezed,
    Object? client = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      startDateTime: freezed == startDateTime
          ? _self.startDateTime
          : startDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDateTime: freezed == endDateTime
          ? _self.endDateTime
          : endDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      themeId: freezed == themeId
          ? _self.themeId
          : themeId // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundImageUrl: freezed == backgroundImageUrl
          ? _self.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as EventStatus?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalGuests: freezed == totalGuests
          ? _self.totalGuests
          : totalGuests // ignore: cast_nullable_to_non_nullable
              as int?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as dynamic,
      totalMedia: freezed == totalMedia
          ? _self.totalMedia
          : totalMedia // ignore: cast_nullable_to_non_nullable
              as int?,
      totals: freezed == totals
          ? _self.totals
          : totals // ignore: cast_nullable_to_non_nullable
              as Totals?,
      logoUrl: freezed == logoUrl
          ? _self.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      cameraSkinId: freezed == cameraSkinId
          ? _self.cameraSkinId
          : cameraSkinId // ignore: cast_nullable_to_non_nullable
              as String?,
      filterPresetId: freezed == filterPresetId
          ? _self.filterPresetId
          : filterPresetId // ignore: cast_nullable_to_non_nullable
              as String?,
      allowGalleryUpload: freezed == allowGalleryUpload
          ? _self.allowGalleryUpload
          : allowGalleryUpload // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowViewOthersMedia: freezed == allowViewOthersMedia
          ? _self.allowViewOthersMedia
          : allowViewOthersMedia // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowShortMessage: freezed == allowShortMessage
          ? _self.allowShortMessage
          : allowShortMessage // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowShortVideo: freezed == allowShortVideo
          ? _self.allowShortVideo
          : allowShortVideo // ignore: cast_nullable_to_non_nullable
              as bool?,
      shortVideoDuration: freezed == shortVideoDuration
          ? _self.shortVideoDuration
          : shortVideoDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      requireHostApproval: freezed == requireHostApproval
          ? _self.requireHostApproval
          : requireHostApproval // ignore: cast_nullable_to_non_nullable
              as bool?,
      autoDeleteAfterHours: freezed == autoDeleteAfterHours
          ? _self.autoDeleteAfterHours
          : autoDeleteAfterHours // ignore: cast_nullable_to_non_nullable
              as int?,
      makeEventPublicAfterExpiry: freezed == makeEventPublicAfterExpiry
          ? _self.makeEventPublicAfterExpiry
          : makeEventPublicAfterExpiry // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowPrintedAlbum: freezed == allowPrintedAlbum
          ? _self.allowPrintedAlbum
          : allowPrintedAlbum // ignore: cast_nullable_to_non_nullable
              as bool?,
      numberOfPrintedPhotos: freezed == numberOfPrintedPhotos
          ? _self.numberOfPrintedPhotos
          : numberOfPrintedPhotos // ignore: cast_nullable_to_non_nullable
              as int?,
      allowGifts: freezed == allowGifts
          ? _self.allowGifts
          : allowGifts // ignore: cast_nullable_to_non_nullable
              as bool?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      clientId: freezed == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as String?,
      client: freezed == client
          ? _self.client
          : client // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
      return null;
    }

    return $TotalsCopyWith<$Res>(_self.totals!, (value) {
      return _then(_self.copyWith(totals: value));
    });
  }

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get client {
    if (_self.client == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_self.client!, (value) {
      return _then(_self.copyWith(client: value));
    });
  }
}

/// Adds pattern-matching-related methods to [EventDatum].
extension EventDatumPatterns on EventDatum {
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
    TResult Function(_EventDatum value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventDatum() when $default != null:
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
    TResult Function(_EventDatum value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventDatum():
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
    TResult? Function(_EventDatum value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventDatum() when $default != null:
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
            @JsonKey(name: "eventName") String? eventName,
            @JsonKey(name: "startDateTime") DateTime? startDateTime,
            @JsonKey(name: "endDateTime") DateTime? endDateTime,
            @JsonKey(name: "themeId") String? themeId,
            @JsonKey(name: "backgroundImageUrl") dynamic backgroundImageUrl,
            @JsonKey(name: "status") EventStatus? status,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "totalGuests") int? totalGuests,
            @JsonKey(name: "icon") dynamic icon,
            @JsonKey(name: "totalMedia") int? totalMedia,
            @JsonKey(name: "totals") Totals? totals,
            @JsonKey(name: "logoUrl") String? logoUrl,
            @JsonKey(name: "cameraSkinId") String? cameraSkinId,
            @JsonKey(name: "filterPresetId") String? filterPresetId,
            @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
            @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
            @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
            @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
            @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
            @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
            @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
            @JsonKey(name: "makeEventPublicAfterExpiry")
            bool? makeEventPublicAfterExpiry,
            @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
            @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
            @JsonKey(name: "allowGifts") bool? allowGifts,
            @JsonKey(name: "location") String? location,
            @JsonKey(name: "clientId") String? clientId,
            @JsonKey(name: "client") UserModel? client,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventDatum() when $default != null:
        return $default(
            _that.id,
            _that.eventName,
            _that.startDateTime,
            _that.endDateTime,
            _that.themeId,
            _that.backgroundImageUrl,
            _that.status,
            _that.createdAt,
            _that.totalGuests,
            _that.icon,
            _that.totalMedia,
            _that.totals,
            _that.logoUrl,
            _that.cameraSkinId,
            _that.filterPresetId,
            _that.allowGalleryUpload,
            _that.allowViewOthersMedia,
            _that.allowShortMessage,
            _that.allowShortVideo,
            _that.shortVideoDuration,
            _that.requireHostApproval,
            _that.autoDeleteAfterHours,
            _that.makeEventPublicAfterExpiry,
            _that.allowPrintedAlbum,
            _that.numberOfPrintedPhotos,
            _that.allowGifts,
            _that.location,
            _that.clientId,
            _that.client,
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
            @JsonKey(name: "eventName") String? eventName,
            @JsonKey(name: "startDateTime") DateTime? startDateTime,
            @JsonKey(name: "endDateTime") DateTime? endDateTime,
            @JsonKey(name: "themeId") String? themeId,
            @JsonKey(name: "backgroundImageUrl") dynamic backgroundImageUrl,
            @JsonKey(name: "status") EventStatus? status,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "totalGuests") int? totalGuests,
            @JsonKey(name: "icon") dynamic icon,
            @JsonKey(name: "totalMedia") int? totalMedia,
            @JsonKey(name: "totals") Totals? totals,
            @JsonKey(name: "logoUrl") String? logoUrl,
            @JsonKey(name: "cameraSkinId") String? cameraSkinId,
            @JsonKey(name: "filterPresetId") String? filterPresetId,
            @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
            @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
            @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
            @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
            @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
            @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
            @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
            @JsonKey(name: "makeEventPublicAfterExpiry")
            bool? makeEventPublicAfterExpiry,
            @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
            @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
            @JsonKey(name: "allowGifts") bool? allowGifts,
            @JsonKey(name: "location") String? location,
            @JsonKey(name: "clientId") String? clientId,
            @JsonKey(name: "client") UserModel? client,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventDatum():
        return $default(
            _that.id,
            _that.eventName,
            _that.startDateTime,
            _that.endDateTime,
            _that.themeId,
            _that.backgroundImageUrl,
            _that.status,
            _that.createdAt,
            _that.totalGuests,
            _that.icon,
            _that.totalMedia,
            _that.totals,
            _that.logoUrl,
            _that.cameraSkinId,
            _that.filterPresetId,
            _that.allowGalleryUpload,
            _that.allowViewOthersMedia,
            _that.allowShortMessage,
            _that.allowShortVideo,
            _that.shortVideoDuration,
            _that.requireHostApproval,
            _that.autoDeleteAfterHours,
            _that.makeEventPublicAfterExpiry,
            _that.allowPrintedAlbum,
            _that.numberOfPrintedPhotos,
            _that.allowGifts,
            _that.location,
            _that.clientId,
            _that.client,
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
            @JsonKey(name: "eventName") String? eventName,
            @JsonKey(name: "startDateTime") DateTime? startDateTime,
            @JsonKey(name: "endDateTime") DateTime? endDateTime,
            @JsonKey(name: "themeId") String? themeId,
            @JsonKey(name: "backgroundImageUrl") dynamic backgroundImageUrl,
            @JsonKey(name: "status") EventStatus? status,
            @JsonKey(name: "createdAt") DateTime? createdAt,
            @JsonKey(name: "totalGuests") int? totalGuests,
            @JsonKey(name: "icon") dynamic icon,
            @JsonKey(name: "totalMedia") int? totalMedia,
            @JsonKey(name: "totals") Totals? totals,
            @JsonKey(name: "logoUrl") String? logoUrl,
            @JsonKey(name: "cameraSkinId") String? cameraSkinId,
            @JsonKey(name: "filterPresetId") String? filterPresetId,
            @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
            @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
            @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
            @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
            @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
            @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
            @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
            @JsonKey(name: "makeEventPublicAfterExpiry")
            bool? makeEventPublicAfterExpiry,
            @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
            @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
            @JsonKey(name: "allowGifts") bool? allowGifts,
            @JsonKey(name: "location") String? location,
            @JsonKey(name: "clientId") String? clientId,
            @JsonKey(name: "client") UserModel? client,
            @JsonKey(name: "updatedAt") DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventDatum() when $default != null:
        return $default(
            _that.id,
            _that.eventName,
            _that.startDateTime,
            _that.endDateTime,
            _that.themeId,
            _that.backgroundImageUrl,
            _that.status,
            _that.createdAt,
            _that.totalGuests,
            _that.icon,
            _that.totalMedia,
            _that.totals,
            _that.logoUrl,
            _that.cameraSkinId,
            _that.filterPresetId,
            _that.allowGalleryUpload,
            _that.allowViewOthersMedia,
            _that.allowShortMessage,
            _that.allowShortVideo,
            _that.shortVideoDuration,
            _that.requireHostApproval,
            _that.autoDeleteAfterHours,
            _that.makeEventPublicAfterExpiry,
            _that.allowPrintedAlbum,
            _that.numberOfPrintedPhotos,
            _that.allowGifts,
            _that.location,
            _that.clientId,
            _that.client,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EventDatum implements EventDatum {
  const _EventDatum(
      {@JsonKey(name: "id") this.id,
      @JsonKey(name: "eventName") this.eventName,
      @JsonKey(name: "startDateTime") this.startDateTime,
      @JsonKey(name: "endDateTime") this.endDateTime,
      @JsonKey(name: "themeId") this.themeId,
      @JsonKey(name: "backgroundImageUrl") this.backgroundImageUrl,
      @JsonKey(name: "status") this.status,
      @JsonKey(name: "createdAt") this.createdAt,
      @JsonKey(name: "totalGuests") this.totalGuests,
      @JsonKey(name: "icon") this.icon,
      @JsonKey(name: "totalMedia") this.totalMedia,
      @JsonKey(name: "totals") this.totals,
      @JsonKey(name: "logoUrl") this.logoUrl,
      @JsonKey(name: "cameraSkinId") this.cameraSkinId,
      @JsonKey(name: "filterPresetId") this.filterPresetId,
      @JsonKey(name: "allowGalleryUpload") this.allowGalleryUpload,
      @JsonKey(name: "allowViewOthersMedia") this.allowViewOthersMedia,
      @JsonKey(name: "allowShortMessage") this.allowShortMessage,
      @JsonKey(name: "allowShortVideo") this.allowShortVideo,
      @JsonKey(name: "shortVideoDuration") this.shortVideoDuration,
      @JsonKey(name: "requireHostApproval") this.requireHostApproval,
      @JsonKey(name: "autoDeleteAfterHours") this.autoDeleteAfterHours,
      @JsonKey(name: "makeEventPublicAfterExpiry")
      this.makeEventPublicAfterExpiry,
      @JsonKey(name: "allowPrintedAlbum") this.allowPrintedAlbum,
      @JsonKey(name: "numberOfPrintedPhotos") this.numberOfPrintedPhotos,
      @JsonKey(name: "allowGifts") this.allowGifts,
      @JsonKey(name: "location") this.location,
      @JsonKey(name: "clientId") this.clientId,
      @JsonKey(name: "client") this.client,
      @JsonKey(name: "updatedAt") this.updatedAt});
  factory _EventDatum.fromJson(Map<String, dynamic> json) =>
      _$EventDatumFromJson(json);

  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "eventName")
  final String? eventName;
  @override
  @JsonKey(name: "startDateTime")
  final DateTime? startDateTime;
  @override
  @JsonKey(name: "endDateTime")
  final DateTime? endDateTime;
  @override
  @JsonKey(name: "themeId")
  final String? themeId;
  @override
  @JsonKey(name: "backgroundImageUrl")
  final dynamic backgroundImageUrl;
  @override
  @JsonKey(name: "status")
  final EventStatus? status;
  @override
  @JsonKey(name: "createdAt")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "totalGuests")
  final int? totalGuests;
  @override
  @JsonKey(name: "icon")
  final dynamic icon;
  @override
  @JsonKey(name: "totalMedia")
  final int? totalMedia;
  @override
  @JsonKey(name: "totals")
  final Totals? totals;
  @override
  @JsonKey(name: "logoUrl")
  final String? logoUrl;
  @override
  @JsonKey(name: "cameraSkinId")
  final String? cameraSkinId;
  @override
  @JsonKey(name: "filterPresetId")
  final String? filterPresetId;
  @override
  @JsonKey(name: "allowGalleryUpload")
  final bool? allowGalleryUpload;
  @override
  @JsonKey(name: "allowViewOthersMedia")
  final bool? allowViewOthersMedia;
  @override
  @JsonKey(name: "allowShortMessage")
  final bool? allowShortMessage;
  @override
  @JsonKey(name: "allowShortVideo")
  final bool? allowShortVideo;
  @override
  @JsonKey(name: "shortVideoDuration")
  final int? shortVideoDuration;
  @override
  @JsonKey(name: "requireHostApproval")
  final bool? requireHostApproval;
  @override
  @JsonKey(name: "autoDeleteAfterHours")
  final int? autoDeleteAfterHours;
  @override
  @JsonKey(name: "makeEventPublicAfterExpiry")
  final bool? makeEventPublicAfterExpiry;
  @override
  @JsonKey(name: "allowPrintedAlbum")
  final bool? allowPrintedAlbum;
  @override
  @JsonKey(name: "numberOfPrintedPhotos")
  final int? numberOfPrintedPhotos;
  @override
  @JsonKey(name: "allowGifts")
  final bool? allowGifts;
  @override
  @JsonKey(name: "location")
  final String? location;
  @override
  @JsonKey(name: "clientId")
  final String? clientId;
  @override
  @JsonKey(name: "client")
  final UserModel? client;
  @override
  @JsonKey(name: "updatedAt")
  final DateTime? updatedAt;

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventDatumCopyWith<_EventDatum> get copyWith =>
      __$EventDatumCopyWithImpl<_EventDatum>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventDatumToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventDatum &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.themeId, themeId) || other.themeId == themeId) &&
            const DeepCollectionEquality()
                .equals(other.backgroundImageUrl, backgroundImageUrl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.totalGuests, totalGuests) ||
                other.totalGuests == totalGuests) &&
            const DeepCollectionEquality().equals(other.icon, icon) &&
            (identical(other.totalMedia, totalMedia) ||
                other.totalMedia == totalMedia) &&
            (identical(other.totals, totals) || other.totals == totals) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.cameraSkinId, cameraSkinId) ||
                other.cameraSkinId == cameraSkinId) &&
            (identical(other.filterPresetId, filterPresetId) ||
                other.filterPresetId == filterPresetId) &&
            (identical(other.allowGalleryUpload, allowGalleryUpload) ||
                other.allowGalleryUpload == allowGalleryUpload) &&
            (identical(other.allowViewOthersMedia, allowViewOthersMedia) ||
                other.allowViewOthersMedia == allowViewOthersMedia) &&
            (identical(other.allowShortMessage, allowShortMessage) ||
                other.allowShortMessage == allowShortMessage) &&
            (identical(other.allowShortVideo, allowShortVideo) ||
                other.allowShortVideo == allowShortVideo) &&
            (identical(other.shortVideoDuration, shortVideoDuration) ||
                other.shortVideoDuration == shortVideoDuration) &&
            (identical(other.requireHostApproval, requireHostApproval) ||
                other.requireHostApproval == requireHostApproval) &&
            (identical(other.autoDeleteAfterHours, autoDeleteAfterHours) ||
                other.autoDeleteAfterHours == autoDeleteAfterHours) &&
            (identical(other.makeEventPublicAfterExpiry,
                    makeEventPublicAfterExpiry) ||
                other.makeEventPublicAfterExpiry ==
                    makeEventPublicAfterExpiry) &&
            (identical(other.allowPrintedAlbum, allowPrintedAlbum) ||
                other.allowPrintedAlbum == allowPrintedAlbum) &&
            (identical(other.numberOfPrintedPhotos, numberOfPrintedPhotos) ||
                other.numberOfPrintedPhotos == numberOfPrintedPhotos) &&
            (identical(other.allowGifts, allowGifts) ||
                other.allowGifts == allowGifts) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.client, client) || other.client == client) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        eventName,
        startDateTime,
        endDateTime,
        themeId,
        const DeepCollectionEquality().hash(backgroundImageUrl),
        status,
        createdAt,
        totalGuests,
        const DeepCollectionEquality().hash(icon),
        totalMedia,
        totals,
        logoUrl,
        cameraSkinId,
        filterPresetId,
        allowGalleryUpload,
        allowViewOthersMedia,
        allowShortMessage,
        allowShortVideo,
        shortVideoDuration,
        requireHostApproval,
        autoDeleteAfterHours,
        makeEventPublicAfterExpiry,
        allowPrintedAlbum,
        numberOfPrintedPhotos,
        allowGifts,
        location,
        clientId,
        client,
        updatedAt
      ]);

  @override
  String toString() {
    return 'EventDatum(id: $id, eventName: $eventName, startDateTime: $startDateTime, endDateTime: $endDateTime, themeId: $themeId, backgroundImageUrl: $backgroundImageUrl, status: $status, createdAt: $createdAt, totalGuests: $totalGuests, icon: $icon, totalMedia: $totalMedia, totals: $totals, logoUrl: $logoUrl, cameraSkinId: $cameraSkinId, filterPresetId: $filterPresetId, allowGalleryUpload: $allowGalleryUpload, allowViewOthersMedia: $allowViewOthersMedia, allowShortMessage: $allowShortMessage, allowShortVideo: $allowShortVideo, shortVideoDuration: $shortVideoDuration, requireHostApproval: $requireHostApproval, autoDeleteAfterHours: $autoDeleteAfterHours, makeEventPublicAfterExpiry: $makeEventPublicAfterExpiry, allowPrintedAlbum: $allowPrintedAlbum, numberOfPrintedPhotos: $numberOfPrintedPhotos, allowGifts: $allowGifts, location: $location, clientId: $clientId, client: $client, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$EventDatumCopyWith<$Res>
    implements $EventDatumCopyWith<$Res> {
  factory _$EventDatumCopyWith(
          _EventDatum value, $Res Function(_EventDatum) _then) =
      __$EventDatumCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") String? id,
      @JsonKey(name: "eventName") String? eventName,
      @JsonKey(name: "startDateTime") DateTime? startDateTime,
      @JsonKey(name: "endDateTime") DateTime? endDateTime,
      @JsonKey(name: "themeId") String? themeId,
      @JsonKey(name: "backgroundImageUrl") dynamic backgroundImageUrl,
      @JsonKey(name: "status") EventStatus? status,
      @JsonKey(name: "createdAt") DateTime? createdAt,
      @JsonKey(name: "totalGuests") int? totalGuests,
      @JsonKey(name: "icon") dynamic icon,
      @JsonKey(name: "totalMedia") int? totalMedia,
      @JsonKey(name: "totals") Totals? totals,
      @JsonKey(name: "logoUrl") String? logoUrl,
      @JsonKey(name: "cameraSkinId") String? cameraSkinId,
      @JsonKey(name: "filterPresetId") String? filterPresetId,
      @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
      @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
      @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
      @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
      @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
      @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
      @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
      @JsonKey(name: "makeEventPublicAfterExpiry")
      bool? makeEventPublicAfterExpiry,
      @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
      @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
      @JsonKey(name: "allowGifts") bool? allowGifts,
      @JsonKey(name: "location") String? location,
      @JsonKey(name: "clientId") String? clientId,
      @JsonKey(name: "client") UserModel? client,
      @JsonKey(name: "updatedAt") DateTime? updatedAt});

  @override
  $TotalsCopyWith<$Res>? get totals;
  @override
  $UserModelCopyWith<$Res>? get client;
}

/// @nodoc
class __$EventDatumCopyWithImpl<$Res> implements _$EventDatumCopyWith<$Res> {
  __$EventDatumCopyWithImpl(this._self, this._then);

  final _EventDatum _self;
  final $Res Function(_EventDatum) _then;

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? eventName = freezed,
    Object? startDateTime = freezed,
    Object? endDateTime = freezed,
    Object? themeId = freezed,
    Object? backgroundImageUrl = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? totalGuests = freezed,
    Object? icon = freezed,
    Object? totalMedia = freezed,
    Object? totals = freezed,
    Object? logoUrl = freezed,
    Object? cameraSkinId = freezed,
    Object? filterPresetId = freezed,
    Object? allowGalleryUpload = freezed,
    Object? allowViewOthersMedia = freezed,
    Object? allowShortMessage = freezed,
    Object? allowShortVideo = freezed,
    Object? shortVideoDuration = freezed,
    Object? requireHostApproval = freezed,
    Object? autoDeleteAfterHours = freezed,
    Object? makeEventPublicAfterExpiry = freezed,
    Object? allowPrintedAlbum = freezed,
    Object? numberOfPrintedPhotos = freezed,
    Object? allowGifts = freezed,
    Object? location = freezed,
    Object? clientId = freezed,
    Object? client = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_EventDatum(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      startDateTime: freezed == startDateTime
          ? _self.startDateTime
          : startDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDateTime: freezed == endDateTime
          ? _self.endDateTime
          : endDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      themeId: freezed == themeId
          ? _self.themeId
          : themeId // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundImageUrl: freezed == backgroundImageUrl
          ? _self.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as EventStatus?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalGuests: freezed == totalGuests
          ? _self.totalGuests
          : totalGuests // ignore: cast_nullable_to_non_nullable
              as int?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as dynamic,
      totalMedia: freezed == totalMedia
          ? _self.totalMedia
          : totalMedia // ignore: cast_nullable_to_non_nullable
              as int?,
      totals: freezed == totals
          ? _self.totals
          : totals // ignore: cast_nullable_to_non_nullable
              as Totals?,
      logoUrl: freezed == logoUrl
          ? _self.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      cameraSkinId: freezed == cameraSkinId
          ? _self.cameraSkinId
          : cameraSkinId // ignore: cast_nullable_to_non_nullable
              as String?,
      filterPresetId: freezed == filterPresetId
          ? _self.filterPresetId
          : filterPresetId // ignore: cast_nullable_to_non_nullable
              as String?,
      allowGalleryUpload: freezed == allowGalleryUpload
          ? _self.allowGalleryUpload
          : allowGalleryUpload // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowViewOthersMedia: freezed == allowViewOthersMedia
          ? _self.allowViewOthersMedia
          : allowViewOthersMedia // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowShortMessage: freezed == allowShortMessage
          ? _self.allowShortMessage
          : allowShortMessage // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowShortVideo: freezed == allowShortVideo
          ? _self.allowShortVideo
          : allowShortVideo // ignore: cast_nullable_to_non_nullable
              as bool?,
      shortVideoDuration: freezed == shortVideoDuration
          ? _self.shortVideoDuration
          : shortVideoDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      requireHostApproval: freezed == requireHostApproval
          ? _self.requireHostApproval
          : requireHostApproval // ignore: cast_nullable_to_non_nullable
              as bool?,
      autoDeleteAfterHours: freezed == autoDeleteAfterHours
          ? _self.autoDeleteAfterHours
          : autoDeleteAfterHours // ignore: cast_nullable_to_non_nullable
              as int?,
      makeEventPublicAfterExpiry: freezed == makeEventPublicAfterExpiry
          ? _self.makeEventPublicAfterExpiry
          : makeEventPublicAfterExpiry // ignore: cast_nullable_to_non_nullable
              as bool?,
      allowPrintedAlbum: freezed == allowPrintedAlbum
          ? _self.allowPrintedAlbum
          : allowPrintedAlbum // ignore: cast_nullable_to_non_nullable
              as bool?,
      numberOfPrintedPhotos: freezed == numberOfPrintedPhotos
          ? _self.numberOfPrintedPhotos
          : numberOfPrintedPhotos // ignore: cast_nullable_to_non_nullable
              as int?,
      allowGifts: freezed == allowGifts
          ? _self.allowGifts
          : allowGifts // ignore: cast_nullable_to_non_nullable
              as bool?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      clientId: freezed == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as String?,
      client: freezed == client
          ? _self.client
          : client // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
      return null;
    }

    return $TotalsCopyWith<$Res>(_self.totals!, (value) {
      return _then(_self.copyWith(totals: value));
    });
  }

  /// Create a copy of EventDatum
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get client {
    if (_self.client == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_self.client!, (value) {
      return _then(_self.copyWith(client: value));
    });
  }
}

/// @nodoc
mixin _$Totals {
  @JsonKey(name: "totalGuests")
  int? get totalGuests;
  @JsonKey(name: "totalGiftCount")
  int? get totalGiftCount;
  @JsonKey(name: "totalGiftAmount")
  int? get totalGiftAmount;
  @JsonKey(name: "totalMessageCount")
  int? get totalMessageCount;
  @JsonKey(name: "totalMediaCount")
  int? get totalMediaCount;

  /// Create a copy of Totals
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TotalsCopyWith<Totals> get copyWith =>
      _$TotalsCopyWithImpl<Totals>(this as Totals, _$identity);

  /// Serializes this Totals to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Totals &&
            (identical(other.totalGuests, totalGuests) ||
                other.totalGuests == totalGuests) &&
            (identical(other.totalGiftCount, totalGiftCount) ||
                other.totalGiftCount == totalGiftCount) &&
            (identical(other.totalGiftAmount, totalGiftAmount) ||
                other.totalGiftAmount == totalGiftAmount) &&
            (identical(other.totalMessageCount, totalMessageCount) ||
                other.totalMessageCount == totalMessageCount) &&
            (identical(other.totalMediaCount, totalMediaCount) ||
                other.totalMediaCount == totalMediaCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalGuests, totalGiftCount,
      totalGiftAmount, totalMessageCount, totalMediaCount);

  @override
  String toString() {
    return 'Totals(totalGuests: $totalGuests, totalGiftCount: $totalGiftCount, totalGiftAmount: $totalGiftAmount, totalMessageCount: $totalMessageCount, totalMediaCount: $totalMediaCount)';
  }
}

/// @nodoc
abstract mixin class $TotalsCopyWith<$Res> {
  factory $TotalsCopyWith(Totals value, $Res Function(Totals) _then) =
      _$TotalsCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "totalGuests") int? totalGuests,
      @JsonKey(name: "totalGiftCount") int? totalGiftCount,
      @JsonKey(name: "totalGiftAmount") int? totalGiftAmount,
      @JsonKey(name: "totalMessageCount") int? totalMessageCount,
      @JsonKey(name: "totalMediaCount") int? totalMediaCount});
}

/// @nodoc
class _$TotalsCopyWithImpl<$Res> implements $TotalsCopyWith<$Res> {
  _$TotalsCopyWithImpl(this._self, this._then);

  final Totals _self;
  final $Res Function(Totals) _then;

  /// Create a copy of Totals
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalGuests = freezed,
    Object? totalGiftCount = freezed,
    Object? totalGiftAmount = freezed,
    Object? totalMessageCount = freezed,
    Object? totalMediaCount = freezed,
  }) {
    return _then(_self.copyWith(
      totalGuests: freezed == totalGuests
          ? _self.totalGuests
          : totalGuests // ignore: cast_nullable_to_non_nullable
              as int?,
      totalGiftCount: freezed == totalGiftCount
          ? _self.totalGiftCount
          : totalGiftCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalGiftAmount: freezed == totalGiftAmount
          ? _self.totalGiftAmount
          : totalGiftAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalMessageCount: freezed == totalMessageCount
          ? _self.totalMessageCount
          : totalMessageCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalMediaCount: freezed == totalMediaCount
          ? _self.totalMediaCount
          : totalMediaCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Totals].
extension TotalsPatterns on Totals {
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
    TResult Function(_Totals value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Totals() when $default != null:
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
    TResult Function(_Totals value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Totals():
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
    TResult? Function(_Totals value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Totals() when $default != null:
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
            @JsonKey(name: "totalGuests") int? totalGuests,
            @JsonKey(name: "totalGiftCount") int? totalGiftCount,
            @JsonKey(name: "totalGiftAmount") int? totalGiftAmount,
            @JsonKey(name: "totalMessageCount") int? totalMessageCount,
            @JsonKey(name: "totalMediaCount") int? totalMediaCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Totals() when $default != null:
        return $default(
            _that.totalGuests,
            _that.totalGiftCount,
            _that.totalGiftAmount,
            _that.totalMessageCount,
            _that.totalMediaCount);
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
            @JsonKey(name: "totalGuests") int? totalGuests,
            @JsonKey(name: "totalGiftCount") int? totalGiftCount,
            @JsonKey(name: "totalGiftAmount") int? totalGiftAmount,
            @JsonKey(name: "totalMessageCount") int? totalMessageCount,
            @JsonKey(name: "totalMediaCount") int? totalMediaCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Totals():
        return $default(
            _that.totalGuests,
            _that.totalGiftCount,
            _that.totalGiftAmount,
            _that.totalMessageCount,
            _that.totalMediaCount);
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
            @JsonKey(name: "totalGuests") int? totalGuests,
            @JsonKey(name: "totalGiftCount") int? totalGiftCount,
            @JsonKey(name: "totalGiftAmount") int? totalGiftAmount,
            @JsonKey(name: "totalMessageCount") int? totalMessageCount,
            @JsonKey(name: "totalMediaCount") int? totalMediaCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Totals() when $default != null:
        return $default(
            _that.totalGuests,
            _that.totalGiftCount,
            _that.totalGiftAmount,
            _that.totalMessageCount,
            _that.totalMediaCount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Totals implements Totals {
  const _Totals(
      {@JsonKey(name: "totalGuests") this.totalGuests,
      @JsonKey(name: "totalGiftCount") this.totalGiftCount,
      @JsonKey(name: "totalGiftAmount") this.totalGiftAmount,
      @JsonKey(name: "totalMessageCount") this.totalMessageCount,
      @JsonKey(name: "totalMediaCount") this.totalMediaCount});
  factory _Totals.fromJson(Map<String, dynamic> json) => _$TotalsFromJson(json);

  @override
  @JsonKey(name: "totalGuests")
  final int? totalGuests;
  @override
  @JsonKey(name: "totalGiftCount")
  final int? totalGiftCount;
  @override
  @JsonKey(name: "totalGiftAmount")
  final int? totalGiftAmount;
  @override
  @JsonKey(name: "totalMessageCount")
  final int? totalMessageCount;
  @override
  @JsonKey(name: "totalMediaCount")
  final int? totalMediaCount;

  /// Create a copy of Totals
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TotalsCopyWith<_Totals> get copyWith =>
      __$TotalsCopyWithImpl<_Totals>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TotalsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Totals &&
            (identical(other.totalGuests, totalGuests) ||
                other.totalGuests == totalGuests) &&
            (identical(other.totalGiftCount, totalGiftCount) ||
                other.totalGiftCount == totalGiftCount) &&
            (identical(other.totalGiftAmount, totalGiftAmount) ||
                other.totalGiftAmount == totalGiftAmount) &&
            (identical(other.totalMessageCount, totalMessageCount) ||
                other.totalMessageCount == totalMessageCount) &&
            (identical(other.totalMediaCount, totalMediaCount) ||
                other.totalMediaCount == totalMediaCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalGuests, totalGiftCount,
      totalGiftAmount, totalMessageCount, totalMediaCount);

  @override
  String toString() {
    return 'Totals(totalGuests: $totalGuests, totalGiftCount: $totalGiftCount, totalGiftAmount: $totalGiftAmount, totalMessageCount: $totalMessageCount, totalMediaCount: $totalMediaCount)';
  }
}

/// @nodoc
abstract mixin class _$TotalsCopyWith<$Res> implements $TotalsCopyWith<$Res> {
  factory _$TotalsCopyWith(_Totals value, $Res Function(_Totals) _then) =
      __$TotalsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "totalGuests") int? totalGuests,
      @JsonKey(name: "totalGiftCount") int? totalGiftCount,
      @JsonKey(name: "totalGiftAmount") int? totalGiftAmount,
      @JsonKey(name: "totalMessageCount") int? totalMessageCount,
      @JsonKey(name: "totalMediaCount") int? totalMediaCount});
}

/// @nodoc
class __$TotalsCopyWithImpl<$Res> implements _$TotalsCopyWith<$Res> {
  __$TotalsCopyWithImpl(this._self, this._then);

  final _Totals _self;
  final $Res Function(_Totals) _then;

  /// Create a copy of Totals
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalGuests = freezed,
    Object? totalGiftCount = freezed,
    Object? totalGiftAmount = freezed,
    Object? totalMessageCount = freezed,
    Object? totalMediaCount = freezed,
  }) {
    return _then(_Totals(
      totalGuests: freezed == totalGuests
          ? _self.totalGuests
          : totalGuests // ignore: cast_nullable_to_non_nullable
              as int?,
      totalGiftCount: freezed == totalGiftCount
          ? _self.totalGiftCount
          : totalGiftCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalGiftAmount: freezed == totalGiftAmount
          ? _self.totalGiftAmount
          : totalGiftAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalMessageCount: freezed == totalMessageCount
          ? _self.totalMessageCount
          : totalMessageCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalMediaCount: freezed == totalMediaCount
          ? _self.totalMediaCount
          : totalMediaCount // ignore: cast_nullable_to_non_nullable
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
