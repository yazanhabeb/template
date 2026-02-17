// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessagesResponseModel _$MessagesResponseModelFromJson(
        Map<String, dynamic> json) =>
    _MessagesResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MessageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$MessagesResponseModelToJson(
        _MessagesResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_MessageItem _$MessageItemFromJson(Map<String, dynamic> json) => _MessageItem(
      id: json['id'] as String?,
      message: json['message'] as String?,
      isAnonymous: json['isAnonymous'] as bool?,
      senderName: json['senderName'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$MessageItemToJson(_MessageItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'isAnonymous': instance.isAnonymous,
      'senderName': instance.senderName,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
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
