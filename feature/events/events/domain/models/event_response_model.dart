// To parse this JSON data, do
//
//     final eventResponseModel = eventResponseModelFromJson(jsonString);

import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'event_response_model.freezed.dart';
part 'event_response_model.g.dart';

enum EventStatus {
  @JsonValue('1')
  DRAFT('1'),
  @JsonValue('2')
  ACTIVE('2'),
  @JsonValue('3')
  COMPLETED('3'),
  @JsonValue('4')
  CANCELLED('4');

  final String value;
  const EventStatus(this.value);
}

EventResponseModel eventResponseModelFromJson(String str) => EventResponseModel.fromJson(json.decode(str));

String eventResponseModelToJson(EventResponseModel data) => json.encode(data.toJson());

@freezed
abstract class EventResponseModel with _$EventResponseModel {
    const factory EventResponseModel({
        @JsonKey(name: "success")
        bool? success,
        @JsonKey(name: "code")
        int? code,
        @JsonKey(name: "message")
        String? message,
        @JsonKey(name: "meta")
        Meta? meta,
        @JsonKey(name: "data")
        List<EventDatum>? data,
        @JsonKey(name: "errors")
        dynamic errors,
    }) = _EventResponseModel;

    factory EventResponseModel.fromJson(Map<String, dynamic> json) => _$EventResponseModelFromJson(json);
}

@freezed
abstract class EventDatum with _$EventDatum implements PagingDataItem{
    const factory EventDatum({
        @JsonKey(name: "id")
        String? id,
        @JsonKey(name: "eventName")
        String? eventName,
        @JsonKey(name: "startDateTime")
        DateTime? startDateTime,
        @JsonKey(name: "endDateTime")
        DateTime? endDateTime,
        @JsonKey(name: "themeId")
        String? themeId,
        @JsonKey(name: "backgroundImageUrl")
     dynamic backgroundImageUrl,
        @JsonKey(name: "status")
        EventStatus? status,
        @JsonKey(name: "createdAt")
        DateTime? createdAt,
        @JsonKey(name: "totalGuests")
        int? totalGuests,
        @JsonKey(name: "icon")
        dynamic icon,
        @JsonKey(name: "totalMedia")
        int? totalMedia,
        @JsonKey(name: "totals")
        Totals? totals,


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
          @JsonKey(name: "location")
        String? location,
        
        @JsonKey(name: "clientId")
        String? clientId,
        @JsonKey(name: "client")
        UserModel? client,
    
        @JsonKey(name: "updatedAt")
        DateTime? updatedAt,
         
    }) = _EventDatum;

    factory EventDatum.fromJson(Map<String, dynamic> json) => _$EventDatumFromJson(json);
}

@freezed
abstract class Totals with _$Totals {
    const factory Totals({
        @JsonKey(name: "totalGuests")
        int? totalGuests,
        @JsonKey(name: "totalGiftCount")
        int? totalGiftCount,
        @JsonKey(name: "totalGiftAmount")
        int? totalGiftAmount,
        @JsonKey(name: "totalMessageCount")
        int? totalMessageCount,
        @JsonKey(name: "totalMediaCount")
        int? totalMediaCount,
    }) = _Totals;

    factory Totals.fromJson(Map<String, dynamic> json) => _$TotalsFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
    const factory Meta({
        @JsonKey(name: "total")
        int? total,
        @JsonKey(name: "page")
        int? page,
        @JsonKey(name: "size")
        int? size,
    }) = _Meta;

    factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}
