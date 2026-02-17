// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TicketResponseModel _$TicketResponseModelFromJson(Map<String, dynamic> json) =>
    _TicketResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : TicketMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : TicketData.fromJson(json['data'] as Map<String, dynamic>),
      errors: json['errors'],
    );

Map<String, dynamic> _$TicketResponseModelToJson(
        _TicketResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_TicketData _$TicketDataFromJson(Map<String, dynamic> json) => _TicketData(
      id: json['id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      reply: json['reply'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      client: json['client'] == null
          ? null
          : TicketClient.fromJson(json['client'] as Map<String, dynamic>),
      media:
          (json['media'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$TicketDataToJson(_TicketData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'reply': instance.reply,
      'status': instance.status,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'client': instance.client,
      'media': instance.media,
    };

_TicketClient _$TicketClientFromJson(Map<String, dynamic> json) =>
    _TicketClient(
      id: json['id'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$TicketClientToJson(_TicketClient instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'icon': instance.icon,
    };

_TicketMeta _$TicketMetaFromJson(Map<String, dynamic> json) => _TicketMeta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TicketMetaToJson(_TicketMeta instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
