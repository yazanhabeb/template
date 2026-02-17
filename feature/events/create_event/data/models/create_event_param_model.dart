import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'create_event_param_model.freezed.dart';
part 'create_event_param_model.g.dart';

CreateEventParamModel createEventParamModelFromJson(String str) => 
    CreateEventParamModel.fromJson(json.decode(str));

String createEventParamModelToJson(CreateEventParamModel data) => 
    json.encode(data.toJson());

@freezed
abstract class CreateEventParamModel with _$CreateEventParamModel {
  const factory CreateEventParamModel({
    @JsonKey(name: "pricePackageId")
    String? pricePackageId,
    @JsonKey(name: "eventName")
    required String eventName,
    @JsonKey(name: "startDateTime")
    required String startDateTime,
    @JsonKey(name: "endDateTime")
    required String endDateTime,
    @JsonKey(name: "themeId")
    String? themeId,
    @JsonKey(name: "backgroundImageUrl")
    String? backgroundImageUrl,
    @JsonKey(name: "logoUrl")
    String? logoUrl,
    @JsonKey(name: "cameraSkinId")
    String? cameraSkinId,
    @JsonKey(name: "filterPresetId")
    String? filterPresetId,
    @JsonKey(name: "allowGalleryUpload")
    bool? allowGalleryUpload,
    @JsonKey(name: "allowViewOthersMedia")
    bool? allowViewOthersMedia,
    @JsonKey(name: "allowShortMessage")
    bool? allowShortMessage,
    @JsonKey(name: "allowShortVideo")
    bool? allowShortVideo,
    @JsonKey(name: "shortVideoDuration")
    int? shortVideoDuration,
    @JsonKey(name: "requireHostApproval")
    bool? requireHostApproval,
    @JsonKey(name: "location")
    String? location,
    @JsonKey(name: "autoDeleteAfterHours")
    int? autoDeleteAfterHours,
    @JsonKey(name: "makeEventPublicAfterExpiry")
    bool? makeEventPublicAfterExpiry,
    @JsonKey(name: "allowPrintedAlbum")
    bool? allowPrintedAlbum,
    @JsonKey(name: "numberOfPrintedPhotos")
    int? numberOfPrintedPhotos,
    @JsonKey(name: "allowGifts")
    bool? allowGifts,
    @JsonKey(name: "status")
    String? status,
  }) = _CreateEventParamModel;

  factory CreateEventParamModel.fromJson(Map<String, dynamic> json) => 
      _$CreateEventParamModelFromJson(json);
}
