// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionResponseModel _$TransactionResponseModelFromJson(
        Map<String, dynamic> json) =>
    _TransactionResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: const DynamicToStringConverter().fromJson(json['message']),
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TransactionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$TransactionResponseModelToJson(
        _TransactionResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': const DynamicToStringConverter().toJson(instance.message),
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_TransactionItem _$TransactionItemFromJson(Map<String, dynamic> json) =>
    _TransactionItem(
      id: json['id'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      type: json['cardType'] as String?,
      currency: json['currency'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
    );

Map<String, dynamic> _$TransactionItemToJson(_TransactionItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'cardType': instance.type,
      'currency': instance.currency,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'paymentMethod': instance.paymentMethod,
    };

_Meta _$MetaFromJson(Map<String, dynamic> json) => _Meta(
      total: (json['total'] as num?)?.toInt(),
      page: const DynamicToStringConverter().fromJson(json['page']),
      size: const DynamicToStringConverter().fromJson(json['size']),
    );

Map<String, dynamic> _$MetaToJson(_Meta instance) => <String, dynamic>{
      'total': instance.total,
      'page': const DynamicToStringConverter().toJson(instance.page),
      'size': const DynamicToStringConverter().toJson(instance.size),
    };
