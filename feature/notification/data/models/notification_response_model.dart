// ignore_for_file: invalid_annotation_target

import 'dart:math';

import 'package:app_name/core/json_converters/int_to_string_converter.dart';
import 'package:app_name/core/models/core_models/general_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'notification_response_model.freezed.dart';
part 'notification_response_model.g.dart';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

String notificationResponseModelToJson(NotificationResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class NotificationResponseModel extends GeneralResponseModel
    with _$NotificationResponseModel {
  const NotificationResponseModel._();

  const factory NotificationResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @DynamicToStringConverter() @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "products") List<NotificationItem>? data,
    @JsonKey(name: "errors") dynamic errors,
  }) = _NotificationResponseModel;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseModelFromJson(json);
}

extension NotificationResponseFake on NotificationResponseModel {
  /// 🔹 Fake كامل
  static NotificationResponseModel fake({int count = 5}) {
    return NotificationResponseModel(
      success: true,
      code: 200,
      message: "Loading...",
    
      data: List.generate(count, (index) => NotificationItemFake.fake(index)),
      errors: null,
    );
  }

  /// 🔹 نسخة فارغة
  static NotificationResponseModel empty() {
    return const NotificationResponseModel(
      success: true,
      code: 200,
      message: "No data",
      data: [],
    );
  }
}
extension NotificationItemFake on NotificationItem {
  static final _random = Random();

  static NotificationItem fake(int index) {
    return NotificationItem(
      id: index,
      title: _titles[_random.nextInt(_titles.length)],
      body: "This is a fake notification body...",
     
      createdAt: DateTime.now().toString(),
    );
  }

  static const _titles = [
    "New Offer 🔥",
    "Discount Available",
    "New Product Added",
    "Special Deal",
    "Limited Time Offer",
  ];
}
@freezed
abstract class NotificationItem with _$NotificationItem {
  const NotificationItem._();

  const factory NotificationItem({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "title") String? title,
    @JsonKey(name: "body") String? body,
    @JsonKey(name: "type") String? type,
    @JsonKey(name: "data") dynamic data,
    
        @JsonKey(name: "isFavorite") bool? isFavorite,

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
