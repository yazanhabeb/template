// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentSessionModel _$PaymentSessionModelFromJson(Map<String, dynamic> json) =>
    _PaymentSessionModel(
      paymentId: json['paymentId'] as String?,
      paymentUrl: json['paymentUrl'] as String?,
      telrOrderRef: json['telrOrderRef'] as String?,
      amount: json['amount'] as String?,
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$PaymentSessionModelToJson(
        _PaymentSessionModel instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'paymentUrl': instance.paymentUrl,
      'telrOrderRef': instance.telrOrderRef,
      'amount': instance.amount,
      'currency': instance.currency,
    };
