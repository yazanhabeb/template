// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_event_param_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateEventParamModel _$CreateEventParamModelFromJson(
        Map<String, dynamic> json) =>
    _CreateEventParamModel(
      pricePackageId: json['pricePackageId'] as String?,
      eventName: json['eventName'] as String,
      startDateTime: json['startDateTime'] as String,
      endDateTime: json['endDateTime'] as String,
      themeId: json['themeId'] as String?,
      backgroundImageUrl: json['backgroundImageUrl'] as String?,
      logoUrl: json['logoUrl'] as String?,
      cameraSkinId: json['cameraSkinId'] as String?,
      filterPresetId: json['filterPresetId'] as String?,
      allowGalleryUpload: json['allowGalleryUpload'] as bool?,
      allowViewOthersMedia: json['allowViewOthersMedia'] as bool?,
      allowShortMessage: json['allowShortMessage'] as bool?,
      allowShortVideo: json['allowShortVideo'] as bool?,
      shortVideoDuration: (json['shortVideoDuration'] as num?)?.toInt(),
      requireHostApproval: json['requireHostApproval'] as bool?,
      location: json['location'] as String?,
      autoDeleteAfterHours: (json['autoDeleteAfterHours'] as num?)?.toInt(),
      makeEventPublicAfterExpiry: json['makeEventPublicAfterExpiry'] as bool?,
      allowPrintedAlbum: json['allowPrintedAlbum'] as bool?,
      numberOfPrintedPhotos: (json['numberOfPrintedPhotos'] as num?)?.toInt(),
      allowGifts: json['allowGifts'] as bool?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$CreateEventParamModelToJson(
        _CreateEventParamModel instance) =>
    <String, dynamic>{
      'pricePackageId': instance.pricePackageId,
      'eventName': instance.eventName,
      'startDateTime': instance.startDateTime,
      'endDateTime': instance.endDateTime,
      'themeId': instance.themeId,
      'backgroundImageUrl': instance.backgroundImageUrl,
      'logoUrl': instance.logoUrl,
      'cameraSkinId': instance.cameraSkinId,
      'filterPresetId': instance.filterPresetId,
      'allowGalleryUpload': instance.allowGalleryUpload,
      'allowViewOthersMedia': instance.allowViewOthersMedia,
      'allowShortMessage': instance.allowShortMessage,
      'allowShortVideo': instance.allowShortVideo,
      'shortVideoDuration': instance.shortVideoDuration,
      'requireHostApproval': instance.requireHostApproval,
      'location': instance.location,
      'autoDeleteAfterHours': instance.autoDeleteAfterHours,
      'makeEventPublicAfterExpiry': instance.makeEventPublicAfterExpiry,
      'allowPrintedAlbum': instance.allowPrintedAlbum,
      'numberOfPrintedPhotos': instance.numberOfPrintedPhotos,
      'allowGifts': instance.allowGifts,
      'status': instance.status,
    };
