// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventResponseModel _$EventResponseModelFromJson(Map<String, dynamic> json) =>
    _EventResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => EventDatum.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$EventResponseModelToJson(_EventResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_EventDatum _$EventDatumFromJson(Map<String, dynamic> json) => _EventDatum(
      id: json['id'] as String?,
      eventName: json['eventName'] as String?,
      startDateTime: json['startDateTime'] == null
          ? null
          : DateTime.parse(json['startDateTime'] as String),
      endDateTime: json['endDateTime'] == null
          ? null
          : DateTime.parse(json['endDateTime'] as String),
      themeId: json['themeId'] as String?,
      backgroundImageUrl: json['backgroundImageUrl'],
      status: $enumDecodeNullable(_$EventStatusEnumMap, json['status']),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      totalGuests: (json['totalGuests'] as num?)?.toInt(),
      icon: json['icon'],
      totalMedia: (json['totalMedia'] as num?)?.toInt(),
      totals: json['totals'] == null
          ? null
          : Totals.fromJson(json['totals'] as Map<String, dynamic>),
      logoUrl: json['logoUrl'] as String?,
      cameraSkinId: json['cameraSkinId'] as String?,
      filterPresetId: json['filterPresetId'] as String?,
      allowGalleryUpload: json['allowGalleryUpload'] as bool?,
      allowViewOthersMedia: json['allowViewOthersMedia'] as bool?,
      allowShortMessage: json['allowShortMessage'] as bool?,
      allowShortVideo: json['allowShortVideo'] as bool?,
      shortVideoDuration: (json['shortVideoDuration'] as num?)?.toInt(),
      requireHostApproval: json['requireHostApproval'] as bool?,
      autoDeleteAfterHours: (json['autoDeleteAfterHours'] as num?)?.toInt(),
      makeEventPublicAfterExpiry: json['makeEventPublicAfterExpiry'] as bool?,
      allowPrintedAlbum: json['allowPrintedAlbum'] as bool?,
      numberOfPrintedPhotos: (json['numberOfPrintedPhotos'] as num?)?.toInt(),
      allowGifts: json['allowGifts'] as bool?,
      location: json['location'] as String?,
      clientId: json['clientId'] as String?,
      client: json['client'] == null
          ? null
          : UserModel.fromJson(json['client'] as Map<String, dynamic>),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$EventDatumToJson(_EventDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'eventName': instance.eventName,
      'startDateTime': instance.startDateTime?.toIso8601String(),
      'endDateTime': instance.endDateTime?.toIso8601String(),
      'themeId': instance.themeId,
      'backgroundImageUrl': instance.backgroundImageUrl,
      'status': _$EventStatusEnumMap[instance.status],
      'createdAt': instance.createdAt?.toIso8601String(),
      'totalGuests': instance.totalGuests,
      'icon': instance.icon,
      'totalMedia': instance.totalMedia,
      'totals': instance.totals,
      'logoUrl': instance.logoUrl,
      'cameraSkinId': instance.cameraSkinId,
      'filterPresetId': instance.filterPresetId,
      'allowGalleryUpload': instance.allowGalleryUpload,
      'allowViewOthersMedia': instance.allowViewOthersMedia,
      'allowShortMessage': instance.allowShortMessage,
      'allowShortVideo': instance.allowShortVideo,
      'shortVideoDuration': instance.shortVideoDuration,
      'requireHostApproval': instance.requireHostApproval,
      'autoDeleteAfterHours': instance.autoDeleteAfterHours,
      'makeEventPublicAfterExpiry': instance.makeEventPublicAfterExpiry,
      'allowPrintedAlbum': instance.allowPrintedAlbum,
      'numberOfPrintedPhotos': instance.numberOfPrintedPhotos,
      'allowGifts': instance.allowGifts,
      'location': instance.location,
      'clientId': instance.clientId,
      'client': instance.client,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$EventStatusEnumMap = {
  EventStatus.DRAFT: '1',
  EventStatus.ACTIVE: '2',
  EventStatus.COMPLETED: '3',
  EventStatus.CANCELLED: '4',
};

_Totals _$TotalsFromJson(Map<String, dynamic> json) => _Totals(
      totalGuests: (json['totalGuests'] as num?)?.toInt(),
      totalGiftCount: (json['totalGiftCount'] as num?)?.toInt(),
      totalGiftAmount: (json['totalGiftAmount'] as num?)?.toInt(),
      totalMessageCount: (json['totalMessageCount'] as num?)?.toInt(),
      totalMediaCount: (json['totalMediaCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TotalsToJson(_Totals instance) => <String, dynamic>{
      'totalGuests': instance.totalGuests,
      'totalGiftCount': instance.totalGiftCount,
      'totalGiftAmount': instance.totalGiftAmount,
      'totalMessageCount': instance.totalMessageCount,
      'totalMediaCount': instance.totalMediaCount,
    };

_Meta _$MetaFromJson(Map<String, dynamic> json) => _Meta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MetaToJson(_Meta instance) => <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
