// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GiftResponseModel _$GiftResponseModelFromJson(Map<String, dynamic> json) =>
    _GiftResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : GiftMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GiftItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$GiftResponseModelToJson(_GiftResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_GiftItem _$GiftItemFromJson(Map<String, dynamic> json) => _GiftItem(
      id: json['id'] as String?,
      giftId: json['giftId'] as String?,
      paymentId: json['paymentId'] as String?,
      paymentUrl: json['paymentUrl'] as String?,
      telrOrderRef: json['telrOrderRef'] as String?,
      amount: json['amount'],
      currency: json['currency'] as String?,
      message: json['message'] as String?,
      transactionId: json['transactionId'],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$GiftItemToJson(_GiftItem instance) => <String, dynamic>{
      'id': instance.id,
      'giftId': instance.giftId,
      'paymentId': instance.paymentId,
      'paymentUrl': instance.paymentUrl,
      'telrOrderRef': instance.telrOrderRef,
      'amount': instance.amount,
      'currency': instance.currency,
      'message': instance.message,
      'transactionId': instance.transactionId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_GiftMeta _$GiftMetaFromJson(Map<String, dynamic> json) => _GiftMeta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GiftMetaToJson(_GiftMeta instance) => <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
