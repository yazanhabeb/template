import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'messages_response_model.freezed.dart';
part 'messages_response_model.g.dart';

@freezed
abstract class MessagesResponseModel with _$MessagesResponseModel {
  const factory MessagesResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "data") List<MessageItem>? data,
    @JsonKey(name: "errors") dynamic errors,
  }) = _MessagesResponseModel;

  factory MessagesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MessagesResponseModelFromJson(json);
}

@freezed
abstract class MessageItem with _$MessageItem implements PagingDataItem {
  const factory MessageItem({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "isAnonymous") bool? isAnonymous,
    @JsonKey(name: "senderName") String? senderName,
    @JsonKey(name: "createdAt") String? createdAt,
    @JsonKey(name: "updatedAt") String? updatedAt,
  }) = _MessageItem;

  factory MessageItem.fromJson(Map<String, dynamic> json) =>
      _$MessageItemFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "page") int? page,
    @JsonKey(name: "size") int? size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) =>
      _$MetaFromJson(json);
}
