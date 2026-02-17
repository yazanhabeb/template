// ignore_for_file: invalid_annotation_target

import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/json_converters/int_to_string_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'transaction_response_model.freezed.dart';
part 'transaction_response_model.g.dart';

TransactionResponseModel transactionResponseModelFromJson(String str) =>
    TransactionResponseModel.fromJson(json.decode(str));

String transactionResponseModelToJson(TransactionResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class TransactionResponseModel with _$TransactionResponseModel {
  const factory TransactionResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @DynamicToStringConverter() @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "data") List<TransactionItem>? data,
    @JsonKey(name: "errors") dynamic errors,
  }) = _TransactionResponseModel;

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionResponseModelFromJson(json);
}

@freezed
abstract class TransactionItem with _$TransactionItem implements PagingDataItem {
  const factory TransactionItem({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "amount") double? amount,
    @JsonKey(name: "cardType") String? type,
        @JsonKey(name: "currency") String? currency,

    @JsonKey(name: "status") String? status,
    @JsonKey(name: "createdAt") String? createdAt,
    @JsonKey(name: "paymentMethod") String? paymentMethod,
  }) = _TransactionItem;

  factory TransactionItem.fromJson(Map<String, dynamic> json) =>
      _$TransactionItemFromJson(json);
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
