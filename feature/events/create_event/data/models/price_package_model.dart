import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'price_package_model.freezed.dart';
part 'price_package_model.g.dart';

PricePackageResponseModel pricePackageResponseModelFromJson(String str) => 
    PricePackageResponseModel.fromJson(json.decode(str));

String pricePackageResponseModelToJson(PricePackageResponseModel data) => 
    json.encode(data.toJson());

@freezed
abstract class PricePackageResponseModel with _$PricePackageResponseModel {
  const factory PricePackageResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    Meta? meta,
    @JsonKey(name: "data")
    List<PricePackage>? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _PricePackageResponseModel;

  factory PricePackageResponseModel.fromJson(Map<String, dynamic> json) => 
      _$PricePackageResponseModelFromJson(json);
}

@freezed
abstract class PricePackage with _$PricePackage {
  const factory PricePackage({
    @JsonKey(name: "id")
    required String id,
    @JsonKey(name: "name")
    required String name,
    @JsonKey(name: "description")
    String? description,
    @JsonKey(name: "guestLimit")
    int? guestLimit,
    @JsonKey(name: "shotsLimit")
    int? shotsLimit,
    @JsonKey(name: "price")
    String? price,
    @JsonKey(name: "isActive")
    bool? isActive,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
    @JsonKey(name: "updatedAt")
    DateTime? updatedAt,
  }) = _PricePackage;

  factory PricePackage.fromJson(Map<String, dynamic> json) => 
      _$PricePackageFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
   dynamic page,
    @JsonKey(name: "size")
   dynamic size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}
