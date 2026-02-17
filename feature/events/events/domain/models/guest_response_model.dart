import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'guest_response_model.freezed.dart';
part 'guest_response_model.g.dart';

GuestResponseModel guestResponseModelFromJson(String str) =>
    GuestResponseModel.fromJson(json.decode(str));

String guestResponseModelToJson(GuestResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class GuestResponseModel with _$GuestResponseModel {
  const factory GuestResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    GuestMeta? meta,
    @JsonKey(name: "data")
    List<GuestItem>? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _GuestResponseModel;

  factory GuestResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GuestResponseModelFromJson(json);
}

@freezed
abstract class GuestItem with _$GuestItem implements PagingDataItem {
  const factory GuestItem({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "name")
    String? name,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
  }) = _GuestItem;

  factory GuestItem.fromJson(Map<String, dynamic> json) =>
      _$GuestItemFromJson(json);
}

@freezed
abstract class GuestMeta with _$GuestMeta {
  const factory GuestMeta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
    int? page,
    @JsonKey(name: "size")
    int? size,
  }) = _GuestMeta;

  factory GuestMeta.fromJson(Map<String, dynamic> json) =>
      _$GuestMetaFromJson(json);
}
