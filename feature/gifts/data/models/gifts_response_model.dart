// To parse this JSON data, do
//
//     final giftsResponseModel = giftsResponseModelFromJson(jsonString);

// ignore_for_file: invalid_annotation_target

import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/json_converters/int_to_string_converter.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'gifts_response_model.freezed.dart';
part 'gifts_response_model.g.dart';

GiftsResponseModel giftsResponseModelFromJson(String str) => 
    GiftsResponseModel.fromJson(json.decode(str));

String giftsResponseModelToJson(GiftsResponseModel data) => 
    json.encode(data.toJson());

@freezed
abstract class GiftsResponseModel with _$GiftsResponseModel {
  const factory GiftsResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    Meta? meta,
    @JsonKey(name: "data")
    GiftsData? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _GiftsResponseModel;

  factory GiftsResponseModel.fromJson(Map<String, dynamic> json) => 
      _$GiftsResponseModelFromJson(json);
}

@freezed
abstract class GiftsData with _$GiftsData {
  const factory GiftsData({
    @JsonKey(name: "list")
    List<GiftItem>? list,
    @JsonKey(name: "totals")
    GiftsTotals? totals,
  }) = _GiftsData;

  factory GiftsData.fromJson(Map<String, dynamic> json) => 
      _$GiftsDataFromJson(json);
}

@freezed
abstract class GiftItem with _$GiftItem implements PagingDataItem {
  const factory GiftItem({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "amount")
    int? amount,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "transactionId")
    String? transactionId,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
    @JsonKey(name: "withdrawStatus")
    String? withdrawStatus,
    @JsonKey(name: "withdrawnAt")
    DateTime? withdrawnAt,
    @JsonKey(name: "sender")
    Sender? sender,
    @JsonKey(name: "event")
    Event? event,
  }) = _GiftItem;

  factory GiftItem.fromJson(Map<String, dynamic> json) => 
      _$GiftItemFromJson(json);
}

@freezed
abstract class Sender with _$Sender {
  const factory Sender({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "name")
    String? name,
    @JsonKey(name: "icon")
    String? icon,
  }) = _Sender;

  factory Sender.fromJson(Map<String, dynamic> json) => 
      _$SenderFromJson(json);
}

@freezed
abstract class Event with _$Event {
  const factory Event({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "name")
    String? name,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => 
      _$EventFromJson(json);
}

@freezed
abstract class GiftsTotals with _$GiftsTotals {
  const factory GiftsTotals({
    @JsonKey(name: "totalCount")
    int? totalCount,
    @JsonKey(name: "totalAmount")
    int? totalAmount,
    @JsonKey(name: "totalWithdrawn")
    int? totalWithdrawn,
    @JsonKey(name: "totalPending")
    int? totalPending,
  }) = _GiftsTotals;

  factory GiftsTotals.fromJson(Map<String, dynamic> json) => 
      _$GiftsTotalsFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
    int? page,
    @JsonKey(name: "size")
    int? size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => 
      _$MetaFromJson(json);
}
