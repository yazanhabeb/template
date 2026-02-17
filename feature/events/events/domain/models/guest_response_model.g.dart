// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GuestResponseModel _$GuestResponseModelFromJson(Map<String, dynamic> json) =>
    _GuestResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : GuestMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GuestItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$GuestResponseModelToJson(_GuestResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_GuestItem _$GuestItemFromJson(Map<String, dynamic> json) => _GuestItem(
      id: json['id'] as String?,
      name: json['name'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$GuestItemToJson(_GuestItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_GuestMeta _$GuestMetaFromJson(Map<String, dynamic> json) => _GuestMeta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GuestMetaToJson(_GuestMeta instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
