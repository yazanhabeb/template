import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'media_response_model.freezed.dart';
part 'media_response_model.g.dart';

MediaResponseModel mediaResponseModelFromJson(String str) =>
    MediaResponseModel.fromJson(json.decode(str));

String mediaResponseModelToJson(MediaResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class MediaResponseModel with _$MediaResponseModel {
  const factory MediaResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    MediaMeta? meta,
    @JsonKey(name: "data")
    List<MediaItem>? data,
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _MediaResponseModel;

  factory MediaResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MediaResponseModelFromJson(json);
}

@freezed
abstract class MediaItem with _$MediaItem implements PagingDataItem{
  const factory MediaItem({
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "mediaId")
    String? mediaId,
    @JsonKey(name: "type")
    String? type,
    @JsonKey(name: "durationSeconds")
    int? durationSeconds,
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "createdAt")
    DateTime? createdAt,
    @JsonKey(name: "updatedAt")
    DateTime? updatedAt,
  }) = _MediaItem;

  factory MediaItem.fromJson(Map<String, dynamic> json) =>
      _$MediaItemFromJson(json);
}

@freezed
abstract class MediaMeta with _$MediaMeta {
  const factory MediaMeta({
    @JsonKey(name: "total")
    int? total,
    @JsonKey(name: "page")
    int? page,
    @JsonKey(name: "size")
    int? size,
  }) = _MediaMeta;

  factory MediaMeta.fromJson(Map<String, dynamic> json) =>
      _$MediaMetaFromJson(json);
}
