// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uploader_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploaderModel _$UploaderModelFromJson(Map<String, dynamic> json) =>
    _UploaderModel(
      succeeded: json['succeeded'] as bool?,
      loading: json['loading'] as bool?,
      data: json['data'] == null
          ? null
          : Media.fromJson(json['data'] as Map<String, dynamic>),
      errors: json['errors'],
      message: json['message'] == null
          ? null
          : Message.fromJson(json['message'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UploaderModelToJson(_UploaderModel instance) =>
    <String, dynamic>{
      'succeeded': instance.succeeded,
      'loading': instance.loading,
      'data': instance.data,
      'errors': instance.errors,
      'message': instance.message,
    };

_Media _$MediaFromJson(Map<String, dynamic> json) => _Media(
      id: (json['id'] as num?)?.toInt(),
      fileName: json['file_name'] as String?,
      originalName: json['original_name'] as String?,
      size: (json['size'] as num?)?.toInt(),
      path: json['path'] as String?,
    );

Map<String, dynamic> _$MediaToJson(_Media instance) => <String, dynamic>{
      'id': instance.id,
      'file_name': instance.fileName,
      'original_name': instance.originalName,
      'size': instance.size,
      'path': instance.path,
    };

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
      code: json['code'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
    };
