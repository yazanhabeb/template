// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GiftsResponseModel _$GiftsResponseModelFromJson(Map<String, dynamic> json) =>
    _GiftsResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : GiftsData.fromJson(json['data'] as Map<String, dynamic>),
      errors: json['errors'],
    );

Map<String, dynamic> _$GiftsResponseModelToJson(_GiftsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_GiftsData _$GiftsDataFromJson(Map<String, dynamic> json) => _GiftsData(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => GiftItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totals: json['totals'] == null
          ? null
          : GiftsTotals.fromJson(json['totals'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GiftsDataToJson(_GiftsData instance) =>
    <String, dynamic>{
      'list': instance.list,
      'totals': instance.totals,
    };

_GiftItem _$GiftItemFromJson(Map<String, dynamic> json) => _GiftItem(
      id: json['id'] as String?,
      amount: (json['amount'] as num?)?.toInt(),
      message: json['message'] as String?,
      transactionId: json['transactionId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      withdrawStatus: json['withdrawStatus'] as String?,
      withdrawnAt: json['withdrawnAt'] == null
          ? null
          : DateTime.parse(json['withdrawnAt'] as String),
      sender: json['sender'] == null
          ? null
          : Sender.fromJson(json['sender'] as Map<String, dynamic>),
      event: json['event'] == null
          ? null
          : Event.fromJson(json['event'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GiftItemToJson(_GiftItem instance) => <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'message': instance.message,
      'transactionId': instance.transactionId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'withdrawStatus': instance.withdrawStatus,
      'withdrawnAt': instance.withdrawnAt?.toIso8601String(),
      'sender': instance.sender,
      'event': instance.event,
    };

_Sender _$SenderFromJson(Map<String, dynamic> json) => _Sender(
      id: json['id'] as String?,
      name: json['name'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$SenderToJson(_Sender instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
    };

_Event _$EventFromJson(Map<String, dynamic> json) => _Event(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$EventToJson(_Event instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_GiftsTotals _$GiftsTotalsFromJson(Map<String, dynamic> json) => _GiftsTotals(
      totalCount: (json['totalCount'] as num?)?.toInt(),
      totalAmount: (json['totalAmount'] as num?)?.toInt(),
      totalWithdrawn: (json['totalWithdrawn'] as num?)?.toInt(),
      totalPending: (json['totalPending'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GiftsTotalsToJson(_GiftsTotals instance) =>
    <String, dynamic>{
      'totalCount': instance.totalCount,
      'totalAmount': instance.totalAmount,
      'totalWithdrawn': instance.totalWithdrawn,
      'totalPending': instance.totalPending,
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
