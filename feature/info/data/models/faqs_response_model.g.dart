// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faqs_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FaqsResponseModel _$FaqsResponseModelFromJson(Map<String, dynamic> json) =>
    _FaqsResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: const DynamicToStringConverter().fromJson(json['message']),
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FaqItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$FaqsResponseModelToJson(_FaqsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': const DynamicToStringConverter().toJson(instance.message),
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_FaqItem _$FaqItemFromJson(Map<String, dynamic> json) => _FaqItem(
      id: json['id'] as String?,
      question: json['question'] as String?,
      answer: json['answer'] as String?,
    );

Map<String, dynamic> _$FaqItemToJson(_FaqItem instance) => <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'answer': instance.answer,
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
