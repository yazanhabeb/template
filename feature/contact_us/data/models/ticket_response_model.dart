// To parse this JSON data, do
//
//     final ticketResponseModel = ticketResponseModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'ticket_response_model.freezed.dart';
part 'ticket_response_model.g.dart';

TicketResponseModel ticketResponseModelFromJson( str) => 
    TicketResponseModel.fromJson((str));

String ticketResponseModelToJson(TicketResponseModel data) => 
    json.encode(data.toJson());

@freezed
abstract class TicketResponseModel with _$TicketResponseModel {
  const factory TicketResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    TicketMeta? meta,
    @JsonKey(name: "data")
    TicketData? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _TicketResponseModel;

  factory TicketResponseModel.fromJson(Map<String, dynamic> json) => 
      _$TicketResponseModelFromJson(json);
}

// -------------------------------------------------------------
// نموذج بيانات التذكرة (الذي كان يُسمى Data في الاستجابة الأصلية)
// -------------------------------------------------------------
@freezed
abstract class TicketData with _$TicketData {
  const factory TicketData({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "title")
    String? title,
    @JsonKey(name: "description")
    String? description,
    @JsonKey(name: "reply")
    String? reply,
    @JsonKey(name: "status")
    String? status,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
    @JsonKey(name: "updatedAt")
    DateTime? updatedAt,
    @JsonKey(name: "client")
    TicketClient? client, //   TicketClient
    @JsonKey(name: "media")
    List<String>? media,
  }) = _TicketData;

  factory TicketData.fromJson(Map<String, dynamic> json) => 
      _$TicketDataFromJson(json);
}

//  TicketClient
@freezed
abstract class TicketClient with _$TicketClient {
  const factory TicketClient({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "name")
    String? name,
    @JsonKey(name: "phone")
    String? phone,
    @JsonKey(name: "icon")
    String? icon,
  }) = _TicketClient;

  factory TicketClient.fromJson(Map<String, dynamic> json) => 
      _$TicketClientFromJson(json);
}

//   Meta 
@freezed
abstract class TicketMeta with _$TicketMeta {
  const factory TicketMeta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
    int? page,
    @JsonKey(name: "size")
    int? size,
  }) = _TicketMeta;

  factory TicketMeta.fromJson(Map<String, dynamic> json) => 
      _$TicketMetaFromJson(json);
}