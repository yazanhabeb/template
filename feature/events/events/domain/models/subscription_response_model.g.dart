// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubscriptionResponseModel _$SubscriptionResponseModelFromJson(
        Map<String, dynamic> json) =>
    _SubscriptionResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SubscriptionDatum.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$SubscriptionResponseModelToJson(
        _SubscriptionResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_SubscriptionDatum _$SubscriptionDatumFromJson(Map<String, dynamic> json) =>
    _SubscriptionDatum(
      id: json['id'] as String?,
      guestLimit: (json['guestLimit'] as num?)?.toInt(),
      shotsLimit: (json['shotsLimit'] as num?)?.toInt(),
      price: json['price'] as String?,
      status: json['status'] as String?,
      paymentId: json['paymentId'],
      eventId: json['eventId'] as String?,
      pricePackageId: json['pricePackageId'] as String?,
      pricePackage: json['pricePackage'] == null
          ? null
          : PricePackage.fromJson(json['pricePackage'] as Map<String, dynamic>),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'],
      isPaid: json['isPaid'] as bool?,
      paidAt: json['paidAt'],
    );

Map<String, dynamic> _$SubscriptionDatumToJson(_SubscriptionDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'guestLimit': instance.guestLimit,
      'shotsLimit': instance.shotsLimit,
      'price': instance.price,
      'status': instance.status,
      'paymentId': instance.paymentId,
      'eventId': instance.eventId,
      'pricePackageId': instance.pricePackageId,
      'pricePackage': instance.pricePackage,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt,
      'isPaid': instance.isPaid,
      'paidAt': instance.paidAt,
    };
