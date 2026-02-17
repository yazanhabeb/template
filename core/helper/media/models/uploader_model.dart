// To parse this JSON data, do
//
//     final uploaderModel = uploaderModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'uploader_model.freezed.dart';
part 'uploader_model.g.dart';

UploaderModel uploaderModelFromJson(String str) => UploaderModel.fromJson(json.decode(str));

String uploaderModelToJson(UploaderModel data) => json.encode(data.toJson());

@freezed
abstract  class UploaderModel with _$UploaderModel {
    const factory UploaderModel({
        @JsonKey(name: "succeeded")
        bool? succeeded,
        @JsonKey(name: "loading")
        bool? loading,
        @JsonKey(name: "data")
        Media? data,
        @JsonKey(name: "errors")
        dynamic errors,
        @JsonKey(name: "message")
        Message? message,
    }) = _UploaderModel;

    factory UploaderModel.fromJson(Map<String, dynamic> json) => _$UploaderModelFromJson(json);
}

@freezed
abstract  class Media with _$Media{
    const factory Media({
        @JsonKey(name: "id")
        int? id,
        @JsonKey(name: "file_name")
        String? fileName,
        @JsonKey(name: "original_name")
        String? originalName,
        @JsonKey(name: "size")
        int? size,
        @JsonKey(name: "path")
        String? path,
    }) = _Media;

    factory Media.fromJson(Map<String, dynamic> json) => _$MediaFromJson(json);
}

@freezed
abstract  class Message with _$Message {
    const factory Message({
        @JsonKey(name: "code")
        String? code,
        @JsonKey(name: "message")
        String? message,
    }) = _Message;

    factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);
}
