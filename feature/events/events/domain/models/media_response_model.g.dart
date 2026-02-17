// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaResponseModel _$MediaResponseModelFromJson(Map<String, dynamic> json) =>
    _MediaResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : MediaMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MediaItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$MediaResponseModelToJson(_MediaResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_MediaItem _$MediaItemFromJson(Map<String, dynamic> json) => _MediaItem(
      id: json['id'] as String?,
      mediaId: json['mediaId'] as String?,
      type: json['type'] as String?,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
      message: json['message'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$MediaItemToJson(_MediaItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mediaId': instance.mediaId,
      'type': instance.type,
      'durationSeconds': instance.durationSeconds,
      'message': instance.message,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_MediaMeta _$MediaMetaFromJson(Map<String, dynamic> json) => _MediaMeta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MediaMetaToJson(_MediaMeta instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
