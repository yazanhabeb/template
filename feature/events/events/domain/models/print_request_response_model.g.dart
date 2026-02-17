// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_request_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PrintRequestResponseModel _$PrintRequestResponseModelFromJson(
        Map<String, dynamic> json) =>
    _PrintRequestResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : PrintRequestMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PrintRequestItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$PrintRequestResponseModelToJson(
        _PrintRequestResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_PrintRequestItem _$PrintRequestItemFromJson(Map<String, dynamic> json) =>
    _PrintRequestItem(
      id: json['id'] as String?,
      eventId: json['eventId'] as String?,
      eventName: json['eventName'] as String?,
      clientId: json['clientId'] as String?,
      clientName: json['clientName'] as String?,
      status: json['status'] as String?,
      numberOfPhotos: (json['numberOfPhotos'] as num?)?.toInt(),
      isAllPhotos: json['isAllPhotos'] as bool?,
      totalCost: json['totalCost'],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PrintRequestItemToJson(_PrintRequestItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'eventId': instance.eventId,
      'eventName': instance.eventName,
      'clientId': instance.clientId,
      'clientName': instance.clientName,
      'status': instance.status,
      'numberOfPhotos': instance.numberOfPhotos,
      'isAllPhotos': instance.isAllPhotos,
      'totalCost': instance.totalCost,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_PrintRequestMeta _$PrintRequestMetaFromJson(Map<String, dynamic> json) =>
    _PrintRequestMeta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PrintRequestMetaToJson(_PrintRequestMeta instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
