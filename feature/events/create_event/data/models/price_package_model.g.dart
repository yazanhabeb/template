// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_package_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PricePackageResponseModel _$PricePackageResponseModelFromJson(
        Map<String, dynamic> json) =>
    _PricePackageResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PricePackage.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: json['errors'],
    );

Map<String, dynamic> _$PricePackageResponseModelToJson(
        _PricePackageResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_PricePackage _$PricePackageFromJson(Map<String, dynamic> json) =>
    _PricePackage(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      guestLimit: (json['guestLimit'] as num?)?.toInt(),
      shotsLimit: (json['shotsLimit'] as num?)?.toInt(),
      price: json['price'] as String?,
      isActive: json['isActive'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PricePackageToJson(_PricePackage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'guestLimit': instance.guestLimit,
      'shotsLimit': instance.shotsLimit,
      'price': instance.price,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_Meta _$MetaFromJson(Map<String, dynamic> json) => _Meta(
      total: (json['total'] as num?)?.toInt(),
      page: json['page'],
      size: json['size'],
    );

Map<String, dynamic> _$MetaToJson(_Meta instance) => <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
