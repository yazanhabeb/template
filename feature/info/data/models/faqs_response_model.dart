// To parse this JSON data, do
//
//     final faqsResponseModel = faqsResponseModelFromJson(jsonString);

// ignore_for_file: invalid_annotation_target

import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/json_converters/int_to_string_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'faqs_response_model.freezed.dart';
part 'faqs_response_model.g.dart';

FaqsResponseModel faqsResponseModelFromJson(String str) => 
    FaqsResponseModel.fromJson(json.decode(str));

String faqsResponseModelToJson(FaqsResponseModel data) => 
    json.encode(data.toJson());

@freezed
abstract class FaqsResponseModel with _$FaqsResponseModel {
  const factory FaqsResponseModel({
    @JsonKey(name: "success")
    bool? success,
    @JsonKey(name: "code")
    int? code,
    @DynamicToStringConverter()
    @JsonKey(name: "message")
    String? message,
    @JsonKey(name: "meta")
    Meta? meta,       
    
    @JsonKey(name: "data")
    List<FaqItem>? data, 
    
    @JsonKey(name: "errors")
    dynamic errors,
  }) = _FaqsResponseModel;

  factory FaqsResponseModel.fromJson(Map<String, dynamic> json) => 
      _$FaqsResponseModelFromJson(json);
}

// -------------------------------------------------------------
// -------------------------------------------------------------
@freezed
abstract class FaqItem with _$FaqItem implements PagingDataItem {
  const factory FaqItem({
    
    @JsonKey(name: "id")
    String? id,
    @JsonKey(name: "question")
    String? question,
    @JsonKey(name: "answer")
    String? answer,
  }) = _FaqItem;

  factory FaqItem.fromJson(Map<String, dynamic> json) => 
      _$FaqItemFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total")
    int? total,
     @DynamicToStringConverter()
    @JsonKey(name: "page")
    String? page,
     @DynamicToStringConverter()
    @JsonKey(name: "size")
    String? size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => 
      _$MetaFromJson(json);
}