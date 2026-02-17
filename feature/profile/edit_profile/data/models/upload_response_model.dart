import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'upload_response_model.freezed.dart';
part 'upload_response_model.g.dart';

UploadResponseModel uploadResponseModelFromJson(  str) =>
    UploadResponseModel.fromJson( str );

String uploadResponseModelToJson(UploadResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class UploadResponseModel with _$UploadResponseModel {
  const factory UploadResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "data")
    UploadData? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _UploadResponseModel;

  factory UploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UploadResponseModelFromJson(json);
}

@freezed
abstract class UploadData with _$UploadData {
  const factory UploadData({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "path")
    String? path,
    @JsonKey(name: "url")
    String? url,
    @JsonKey(name: "type")
    String? type,
    @JsonKey(name: "size")
    int? size,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
  }) = _UploadData;

  factory UploadData.fromJson(Map<String, dynamic> json) =>
      _$UploadDataFromJson(json);
}
