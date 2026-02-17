// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadResponseModel _$UploadResponseModelFromJson(Map<String, dynamic> json) =>
    _UploadResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UploadData.fromJson(json['data'] as Map<String, dynamic>),
      errors: json['errors'],
    );

Map<String, dynamic> _$UploadResponseModelToJson(
        _UploadResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
      'errors': instance.errors,
    };

_UploadData _$UploadDataFromJson(Map<String, dynamic> json) => _UploadData(
      id: json['id'] as String?,
      path: json['path'] as String?,
      url: json['url'] as String?,
      type: json['type'] as String?,
      size: (json['size'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$UploadDataToJson(_UploadData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'url': instance.url,
      'type': instance.type,
      'size': instance.size,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
