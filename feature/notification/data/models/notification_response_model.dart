// ignore_for_file: invalid_annotation_target

import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/json_converters/int_to_string_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'notification_response_model.freezed.dart';
part 'notification_response_model.g.dart';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

String notificationResponseModelToJson(NotificationResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class NotificationResponseModel with _$NotificationResponseModel {
  const factory NotificationResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @DynamicToStringConverter() @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "data") List<NotificationItem>? data,
    @JsonKey(name: "errors") dynamic errors,
  }) = _NotificationResponseModel;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseModelFromJson(json);
}

@freezed
abstract class NotificationItem with _$NotificationItem implements PagingDataItem {
  const factory NotificationItem({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "title") String? title,
    @JsonKey(name: "body") String? body,
    @JsonKey(name: "type") String? type,
    @JsonKey(name: "data") dynamic data,
    @JsonKey(name: "isRead") bool? isRead,
    @JsonKey(name: "readAt") dynamic readAt,
    @JsonKey(name: "createdAt") String? createdAt,
  }) = _NotificationItem;

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total") int? total,
    @DynamicToStringConverter() @JsonKey(name: "page") String? page,
    @DynamicToStringConverter() @JsonKey(name: "size") String? size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}
