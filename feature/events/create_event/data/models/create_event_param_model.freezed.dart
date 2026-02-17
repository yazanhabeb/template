// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_event_param_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateEventParamModel {
  @JsonKey(name: "pricePackageId")
  String? get pricePackageId;
  @JsonKey(name: "eventName")
  String get eventName;
  @JsonKey(name: "startDateTime")
  String get startDateTime;
  @JsonKey(name: "endDateTime")
  String get endDateTime;
  @JsonKey(name: "themeId")
  String? get themeId;
  @JsonKey(name: "backgroundImageUrl")
  String? get backgroundImageUrl;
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
  @JsonKey(name: "location")
  String? get location;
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
  @JsonKey(name: "status")
  String? get status;

  /// Create a copy of CreateEventParamModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateEventParamModelCopyWith<CreateEventParamModel> get copyWith =>
      _$CreateEventParamModelCopyWithImpl<CreateEventParamModel>(
          this as CreateEventParamModel, _$identity);

  /// Serializes this CreateEventParamModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateEventParamModel &&
            (identical(other.pricePackageId, pricePackageId) ||
                other.pricePackageId == pricePackageId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.themeId, themeId) || other.themeId == themeId) &&
            (identical(other.backgroundImageUrl, backgroundImageUrl) ||
                other.backgroundImageUrl == backgroundImageUrl) &&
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
            (identical(other.location, location) ||
                other.location == location) &&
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
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        pricePackageId,
        eventName,
        startDateTime,
        endDateTime,
        themeId,
        backgroundImageUrl,
        logoUrl,
        cameraSkinId,
        filterPresetId,
        allowGalleryUpload,
        allowViewOthersMedia,
        allowShortMessage,
        allowShortVideo,
        shortVideoDuration,
        requireHostApproval,
        location,
        autoDeleteAfterHours,
        makeEventPublicAfterExpiry,
        allowPrintedAlbum,
        numberOfPrintedPhotos,
        allowGifts,
        status
      ]);

  @override
  String toString() {
    return 'CreateEventParamModel(pricePackageId: $pricePackageId, eventName: $eventName, startDateTime: $startDateTime, endDateTime: $endDateTime, themeId: $themeId, backgroundImageUrl: $backgroundImageUrl, logoUrl: $logoUrl, cameraSkinId: $cameraSkinId, filterPresetId: $filterPresetId, allowGalleryUpload: $allowGalleryUpload, allowViewOthersMedia: $allowViewOthersMedia, allowShortMessage: $allowShortMessage, allowShortVideo: $allowShortVideo, shortVideoDuration: $shortVideoDuration, requireHostApproval: $requireHostApproval, location: $location, autoDeleteAfterHours: $autoDeleteAfterHours, makeEventPublicAfterExpiry: $makeEventPublicAfterExpiry, allowPrintedAlbum: $allowPrintedAlbum, numberOfPrintedPhotos: $numberOfPrintedPhotos, allowGifts: $allowGifts, status: $status)';
  }
}

/// @nodoc
abstract mixin class $CreateEventParamModelCopyWith<$Res> {
  factory $CreateEventParamModelCopyWith(CreateEventParamModel value,
          $Res Function(CreateEventParamModel) _then) =
      _$CreateEventParamModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: "pricePackageId") String? pricePackageId,
      @JsonKey(name: "eventName") String eventName,
      @JsonKey(name: "startDateTime") String startDateTime,
      @JsonKey(name: "endDateTime") String endDateTime,
      @JsonKey(name: "themeId") String? themeId,
      @JsonKey(name: "backgroundImageUrl") String? backgroundImageUrl,
      @JsonKey(name: "logoUrl") String? logoUrl,
      @JsonKey(name: "cameraSkinId") String? cameraSkinId,
      @JsonKey(name: "filterPresetId") String? filterPresetId,
      @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
      @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
      @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
      @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
      @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
      @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
      @JsonKey(name: "location") String? location,
      @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
      @JsonKey(name: "makeEventPublicAfterExpiry")
      bool? makeEventPublicAfterExpiry,
      @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
      @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
      @JsonKey(name: "allowGifts") bool? allowGifts,
      @JsonKey(name: "status") String? status});
}

/// @nodoc
class _$CreateEventParamModelCopyWithImpl<$Res>
    implements $CreateEventParamModelCopyWith<$Res> {
  _$CreateEventParamModelCopyWithImpl(this._self, this._then);

  final CreateEventParamModel _self;
  final $Res Function(CreateEventParamModel) _then;

  /// Create a copy of CreateEventParamModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pricePackageId = freezed,
    Object? eventName = null,
    Object? startDateTime = null,
    Object? endDateTime = null,
    Object? themeId = freezed,
    Object? backgroundImageUrl = freezed,
    Object? logoUrl = freezed,
    Object? cameraSkinId = freezed,
    Object? filterPresetId = freezed,
    Object? allowGalleryUpload = freezed,
    Object? allowViewOthersMedia = freezed,
    Object? allowShortMessage = freezed,
    Object? allowShortVideo = freezed,
    Object? shortVideoDuration = freezed,
    Object? requireHostApproval = freezed,
    Object? location = freezed,
    Object? autoDeleteAfterHours = freezed,
    Object? makeEventPublicAfterExpiry = freezed,
    Object? allowPrintedAlbum = freezed,
    Object? numberOfPrintedPhotos = freezed,
    Object? allowGifts = freezed,
    Object? status = freezed,
  }) {
    return _then(_self.copyWith(
      pricePackageId: freezed == pricePackageId
          ? _self.pricePackageId
          : pricePackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: null == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String,
      startDateTime: null == startDateTime
          ? _self.startDateTime
          : startDateTime // ignore: cast_nullable_to_non_nullable
              as String,
      endDateTime: null == endDateTime
          ? _self.endDateTime
          : endDateTime // ignore: cast_nullable_to_non_nullable
              as String,
      themeId: freezed == themeId
          ? _self.themeId
          : themeId // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundImageUrl: freezed == backgroundImageUrl
          ? _self.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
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
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CreateEventParamModel].
extension CreateEventParamModelPatterns on CreateEventParamModel {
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
    TResult Function(_CreateEventParamModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateEventParamModel() when $default != null:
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
    TResult Function(_CreateEventParamModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventParamModel():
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
    TResult? Function(_CreateEventParamModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventParamModel() when $default != null:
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
            @JsonKey(name: "pricePackageId") String? pricePackageId,
            @JsonKey(name: "eventName") String eventName,
            @JsonKey(name: "startDateTime") String startDateTime,
            @JsonKey(name: "endDateTime") String endDateTime,
            @JsonKey(name: "themeId") String? themeId,
            @JsonKey(name: "backgroundImageUrl") String? backgroundImageUrl,
            @JsonKey(name: "logoUrl") String? logoUrl,
            @JsonKey(name: "cameraSkinId") String? cameraSkinId,
            @JsonKey(name: "filterPresetId") String? filterPresetId,
            @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
            @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
            @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
            @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
            @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
            @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
            @JsonKey(name: "location") String? location,
            @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
            @JsonKey(name: "makeEventPublicAfterExpiry")
            bool? makeEventPublicAfterExpiry,
            @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
            @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
            @JsonKey(name: "allowGifts") bool? allowGifts,
            @JsonKey(name: "status") String? status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateEventParamModel() when $default != null:
        return $default(
            _that.pricePackageId,
            _that.eventName,
            _that.startDateTime,
            _that.endDateTime,
            _that.themeId,
            _that.backgroundImageUrl,
            _that.logoUrl,
            _that.cameraSkinId,
            _that.filterPresetId,
            _that.allowGalleryUpload,
            _that.allowViewOthersMedia,
            _that.allowShortMessage,
            _that.allowShortVideo,
            _that.shortVideoDuration,
            _that.requireHostApproval,
            _that.location,
            _that.autoDeleteAfterHours,
            _that.makeEventPublicAfterExpiry,
            _that.allowPrintedAlbum,
            _that.numberOfPrintedPhotos,
            _that.allowGifts,
            _that.status);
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
            @JsonKey(name: "pricePackageId") String? pricePackageId,
            @JsonKey(name: "eventName") String eventName,
            @JsonKey(name: "startDateTime") String startDateTime,
            @JsonKey(name: "endDateTime") String endDateTime,
            @JsonKey(name: "themeId") String? themeId,
            @JsonKey(name: "backgroundImageUrl") String? backgroundImageUrl,
            @JsonKey(name: "logoUrl") String? logoUrl,
            @JsonKey(name: "cameraSkinId") String? cameraSkinId,
            @JsonKey(name: "filterPresetId") String? filterPresetId,
            @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
            @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
            @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
            @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
            @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
            @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
            @JsonKey(name: "location") String? location,
            @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
            @JsonKey(name: "makeEventPublicAfterExpiry")
            bool? makeEventPublicAfterExpiry,
            @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
            @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
            @JsonKey(name: "allowGifts") bool? allowGifts,
            @JsonKey(name: "status") String? status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventParamModel():
        return $default(
            _that.pricePackageId,
            _that.eventName,
            _that.startDateTime,
            _that.endDateTime,
            _that.themeId,
            _that.backgroundImageUrl,
            _that.logoUrl,
            _that.cameraSkinId,
            _that.filterPresetId,
            _that.allowGalleryUpload,
            _that.allowViewOthersMedia,
            _that.allowShortMessage,
            _that.allowShortVideo,
            _that.shortVideoDuration,
            _that.requireHostApproval,
            _that.location,
            _that.autoDeleteAfterHours,
            _that.makeEventPublicAfterExpiry,
            _that.allowPrintedAlbum,
            _that.numberOfPrintedPhotos,
            _that.allowGifts,
            _that.status);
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
            @JsonKey(name: "pricePackageId") String? pricePackageId,
            @JsonKey(name: "eventName") String eventName,
            @JsonKey(name: "startDateTime") String startDateTime,
            @JsonKey(name: "endDateTime") String endDateTime,
            @JsonKey(name: "themeId") String? themeId,
            @JsonKey(name: "backgroundImageUrl") String? backgroundImageUrl,
            @JsonKey(name: "logoUrl") String? logoUrl,
            @JsonKey(name: "cameraSkinId") String? cameraSkinId,
            @JsonKey(name: "filterPresetId") String? filterPresetId,
            @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
            @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
            @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
            @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
            @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
            @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
            @JsonKey(name: "location") String? location,
            @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
            @JsonKey(name: "makeEventPublicAfterExpiry")
            bool? makeEventPublicAfterExpiry,
            @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
            @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
            @JsonKey(name: "allowGifts") bool? allowGifts,
            @JsonKey(name: "status") String? status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventParamModel() when $default != null:
        return $default(
            _that.pricePackageId,
            _that.eventName,
            _that.startDateTime,
            _that.endDateTime,
            _that.themeId,
            _that.backgroundImageUrl,
            _that.logoUrl,
            _that.cameraSkinId,
            _that.filterPresetId,
            _that.allowGalleryUpload,
            _that.allowViewOthersMedia,
            _that.allowShortMessage,
            _that.allowShortVideo,
            _that.shortVideoDuration,
            _that.requireHostApproval,
            _that.location,
            _that.autoDeleteAfterHours,
            _that.makeEventPublicAfterExpiry,
            _that.allowPrintedAlbum,
            _that.numberOfPrintedPhotos,
            _that.allowGifts,
            _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CreateEventParamModel implements CreateEventParamModel {
  const _CreateEventParamModel(
      {@JsonKey(name: "pricePackageId") this.pricePackageId,
      @JsonKey(name: "eventName") required this.eventName,
      @JsonKey(name: "startDateTime") required this.startDateTime,
      @JsonKey(name: "endDateTime") required this.endDateTime,
      @JsonKey(name: "themeId") this.themeId,
      @JsonKey(name: "backgroundImageUrl") this.backgroundImageUrl,
      @JsonKey(name: "logoUrl") this.logoUrl,
      @JsonKey(name: "cameraSkinId") this.cameraSkinId,
      @JsonKey(name: "filterPresetId") this.filterPresetId,
      @JsonKey(name: "allowGalleryUpload") this.allowGalleryUpload,
      @JsonKey(name: "allowViewOthersMedia") this.allowViewOthersMedia,
      @JsonKey(name: "allowShortMessage") this.allowShortMessage,
      @JsonKey(name: "allowShortVideo") this.allowShortVideo,
      @JsonKey(name: "shortVideoDuration") this.shortVideoDuration,
      @JsonKey(name: "requireHostApproval") this.requireHostApproval,
      @JsonKey(name: "location") this.location,
      @JsonKey(name: "autoDeleteAfterHours") this.autoDeleteAfterHours,
      @JsonKey(name: "makeEventPublicAfterExpiry")
      this.makeEventPublicAfterExpiry,
      @JsonKey(name: "allowPrintedAlbum") this.allowPrintedAlbum,
      @JsonKey(name: "numberOfPrintedPhotos") this.numberOfPrintedPhotos,
      @JsonKey(name: "allowGifts") this.allowGifts,
      @JsonKey(name: "status") this.status});
  factory _CreateEventParamModel.fromJson(Map<String, dynamic> json) =>
      _$CreateEventParamModelFromJson(json);

  @override
  @JsonKey(name: "pricePackageId")
  final String? pricePackageId;
  @override
  @JsonKey(name: "eventName")
  final String eventName;
  @override
  @JsonKey(name: "startDateTime")
  final String startDateTime;
  @override
  @JsonKey(name: "endDateTime")
  final String endDateTime;
  @override
  @JsonKey(name: "themeId")
  final String? themeId;
  @override
  @JsonKey(name: "backgroundImageUrl")
  final String? backgroundImageUrl;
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
  @JsonKey(name: "location")
  final String? location;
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
  @JsonKey(name: "status")
  final String? status;

  /// Create a copy of CreateEventParamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateEventParamModelCopyWith<_CreateEventParamModel> get copyWith =>
      __$CreateEventParamModelCopyWithImpl<_CreateEventParamModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CreateEventParamModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateEventParamModel &&
            (identical(other.pricePackageId, pricePackageId) ||
                other.pricePackageId == pricePackageId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.themeId, themeId) || other.themeId == themeId) &&
            (identical(other.backgroundImageUrl, backgroundImageUrl) ||
                other.backgroundImageUrl == backgroundImageUrl) &&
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
            (identical(other.location, location) ||
                other.location == location) &&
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
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        pricePackageId,
        eventName,
        startDateTime,
        endDateTime,
        themeId,
        backgroundImageUrl,
        logoUrl,
        cameraSkinId,
        filterPresetId,
        allowGalleryUpload,
        allowViewOthersMedia,
        allowShortMessage,
        allowShortVideo,
        shortVideoDuration,
        requireHostApproval,
        location,
        autoDeleteAfterHours,
        makeEventPublicAfterExpiry,
        allowPrintedAlbum,
        numberOfPrintedPhotos,
        allowGifts,
        status
      ]);

  @override
  String toString() {
    return 'CreateEventParamModel(pricePackageId: $pricePackageId, eventName: $eventName, startDateTime: $startDateTime, endDateTime: $endDateTime, themeId: $themeId, backgroundImageUrl: $backgroundImageUrl, logoUrl: $logoUrl, cameraSkinId: $cameraSkinId, filterPresetId: $filterPresetId, allowGalleryUpload: $allowGalleryUpload, allowViewOthersMedia: $allowViewOthersMedia, allowShortMessage: $allowShortMessage, allowShortVideo: $allowShortVideo, shortVideoDuration: $shortVideoDuration, requireHostApproval: $requireHostApproval, location: $location, autoDeleteAfterHours: $autoDeleteAfterHours, makeEventPublicAfterExpiry: $makeEventPublicAfterExpiry, allowPrintedAlbum: $allowPrintedAlbum, numberOfPrintedPhotos: $numberOfPrintedPhotos, allowGifts: $allowGifts, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$CreateEventParamModelCopyWith<$Res>
    implements $CreateEventParamModelCopyWith<$Res> {
  factory _$CreateEventParamModelCopyWith(_CreateEventParamModel value,
          $Res Function(_CreateEventParamModel) _then) =
      __$CreateEventParamModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "pricePackageId") String? pricePackageId,
      @JsonKey(name: "eventName") String eventName,
      @JsonKey(name: "startDateTime") String startDateTime,
      @JsonKey(name: "endDateTime") String endDateTime,
      @JsonKey(name: "themeId") String? themeId,
      @JsonKey(name: "backgroundImageUrl") String? backgroundImageUrl,
      @JsonKey(name: "logoUrl") String? logoUrl,
      @JsonKey(name: "cameraSkinId") String? cameraSkinId,
      @JsonKey(name: "filterPresetId") String? filterPresetId,
      @JsonKey(name: "allowGalleryUpload") bool? allowGalleryUpload,
      @JsonKey(name: "allowViewOthersMedia") bool? allowViewOthersMedia,
      @JsonKey(name: "allowShortMessage") bool? allowShortMessage,
      @JsonKey(name: "allowShortVideo") bool? allowShortVideo,
      @JsonKey(name: "shortVideoDuration") int? shortVideoDuration,
      @JsonKey(name: "requireHostApproval") bool? requireHostApproval,
      @JsonKey(name: "location") String? location,
      @JsonKey(name: "autoDeleteAfterHours") int? autoDeleteAfterHours,
      @JsonKey(name: "makeEventPublicAfterExpiry")
      bool? makeEventPublicAfterExpiry,
      @JsonKey(name: "allowPrintedAlbum") bool? allowPrintedAlbum,
      @JsonKey(name: "numberOfPrintedPhotos") int? numberOfPrintedPhotos,
      @JsonKey(name: "allowGifts") bool? allowGifts,
      @JsonKey(name: "status") String? status});
}

/// @nodoc
class __$CreateEventParamModelCopyWithImpl<$Res>
    implements _$CreateEventParamModelCopyWith<$Res> {
  __$CreateEventParamModelCopyWithImpl(this._self, this._then);

  final _CreateEventParamModel _self;
  final $Res Function(_CreateEventParamModel) _then;

  /// Create a copy of CreateEventParamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pricePackageId = freezed,
    Object? eventName = null,
    Object? startDateTime = null,
    Object? endDateTime = null,
    Object? themeId = freezed,
    Object? backgroundImageUrl = freezed,
    Object? logoUrl = freezed,
    Object? cameraSkinId = freezed,
    Object? filterPresetId = freezed,
    Object? allowGalleryUpload = freezed,
    Object? allowViewOthersMedia = freezed,
    Object? allowShortMessage = freezed,
    Object? allowShortVideo = freezed,
    Object? shortVideoDuration = freezed,
    Object? requireHostApproval = freezed,
    Object? location = freezed,
    Object? autoDeleteAfterHours = freezed,
    Object? makeEventPublicAfterExpiry = freezed,
    Object? allowPrintedAlbum = freezed,
    Object? numberOfPrintedPhotos = freezed,
    Object? allowGifts = freezed,
    Object? status = freezed,
  }) {
    return _then(_CreateEventParamModel(
      pricePackageId: freezed == pricePackageId
          ? _self.pricePackageId
          : pricePackageId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: null == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String,
      startDateTime: null == startDateTime
          ? _self.startDateTime
          : startDateTime // ignore: cast_nullable_to_non_nullable
              as String,
      endDateTime: null == endDateTime
          ? _self.endDateTime
          : endDateTime // ignore: cast_nullable_to_non_nullable
              as String,
      themeId: freezed == themeId
          ? _self.themeId
          : themeId // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundImageUrl: freezed == backgroundImageUrl
          ? _self.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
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
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
