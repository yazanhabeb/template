// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InterestsResponseModel _$InterestsResponseModelFromJson(
        Map<String, dynamic> json) =>
    _InterestsResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => InterestItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$InterestsResponseModelToJson(
        _InterestsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_InterestItem _$InterestItemFromJson(Map<String, dynamic> json) =>
    _InterestItem(
      id: json['id'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$InterestItemToJson(_InterestItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

_Meta _$MetaFromJson(Map<String, dynamic> json) => _Meta(
      total: (json['total'] as num?)?.toInt(),
      page: json['page'],
      size: json['size'],
    );

Map<String, dynamic> _$MetaToJson(_Meta instance) => <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
