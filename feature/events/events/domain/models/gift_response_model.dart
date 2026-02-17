import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'gift_response_model.freezed.dart';
part 'gift_response_model.g.dart';

GiftResponseModel giftResponseModelFromJson(String str) =>
    GiftResponseModel.fromJson(json.decode(str));

String giftResponseModelToJson(GiftResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class GiftResponseModel with _$GiftResponseModel {
  const factory GiftResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    GiftMeta? meta,
    @JsonKey(name: "data")
    List<GiftItem>? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _GiftResponseModel;

  factory GiftResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GiftResponseModelFromJson(json);
}

@freezed
abstract class GiftItem with _$GiftItem implements PagingDataItem {
  const factory GiftItem({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "giftId")
    String? giftId,
    @JsonKey(name: "paymentId")
    String? paymentId,
    @JsonKey(name: "paymentUrl")
    String? paymentUrl,
    @JsonKey(name: "telrOrderRef")
    String? telrOrderRef,
    @JsonKey(name: "amount")
    dynamic amount,
    @JsonKey(name: "currency")
    String? currency,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "transactionId")
    dynamic transactionId,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
    @JsonKey(name: "updatedAt")
    DateTime? updatedAt,
  }) = _GiftItem;

  factory GiftItem.fromJson(Map<String, dynamic> json) =>
      _$GiftItemFromJson(json);
}

@freezed
abstract class GiftMeta with _$GiftMeta {
  const factory GiftMeta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
    int? page,
    @JsonKey(name: "size")
    int? size,
  }) = _GiftMeta;

  factory GiftMeta.fromJson(Map<String, dynamic> json) =>
      _$GiftMetaFromJson(json);
}
