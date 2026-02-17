import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'print_request_response_model.freezed.dart';
part 'print_request_response_model.g.dart';

PrintRequestResponseModel printRequestResponseModelFromJson(String str) =>
    PrintRequestResponseModel.fromJson(json.decode(str));

String printRequestResponseModelToJson(PrintRequestResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract  class PrintRequestResponseModel with _$PrintRequestResponseModel {
  const factory PrintRequestResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    PrintRequestMeta? meta,
    @JsonKey(name: "data")
    List<PrintRequestItem>? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _PrintRequestResponseModel;

  factory PrintRequestResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PrintRequestResponseModelFromJson(json);
}

@freezed
abstract class PrintRequestItem with _$PrintRequestItem implements PagingDataItem {
  const factory PrintRequestItem({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "eventId")
    String? eventId,
    @JsonKey(name: "eventName")
    String? eventName,
    @JsonKey(name: "clientId")
    String? clientId,
    @JsonKey(name: "clientName")
    String? clientName,
    @JsonKey(name: "status")
    String? status,
    @JsonKey(name: "numberOfPhotos")
    int? numberOfPhotos,
    @JsonKey(name: "isAllPhotos")
    bool? isAllPhotos,
    @JsonKey(name: "totalCost")
    dynamic totalCost,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
    @JsonKey(name: "updatedAt")
    DateTime? updatedAt,
  }) = _PrintRequestItem;

  factory PrintRequestItem.fromJson(Map<String, dynamic> json) =>
      _$PrintRequestItemFromJson(json);
}

@freezed
abstract class PrintRequestMeta with _$PrintRequestMeta {
  const factory PrintRequestMeta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
    int? page,
    @JsonKey(name: "size")
    int? size,
  }) = _PrintRequestMeta;

  factory PrintRequestMeta.fromJson(Map<String, dynamic> json) =>
      _$PrintRequestMetaFromJson(json);
}
