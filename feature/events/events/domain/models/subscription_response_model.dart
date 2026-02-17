import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';
import 'package:app_name/feature/events/create_event/data/models/price_package_model.dart';

part 'subscription_response_model.freezed.dart';
part 'subscription_response_model.g.dart';

@freezed
abstract class SubscriptionResponseModel with _$SubscriptionResponseModel {
  const factory SubscriptionResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "data") List<SubscriptionDatum>? data,
    @JsonKey(name: "errors") dynamic errors,
  }) = _SubscriptionResponseModel;

  factory SubscriptionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionResponseModelFromJson(json);
}

@freezed
abstract class SubscriptionDatum with _$SubscriptionDatum {
  const factory SubscriptionDatum({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "guestLimit") int? guestLimit,
    @JsonKey(name: "shotsLimit") int? shotsLimit,
    @JsonKey(name: "price") String? price,
    @JsonKey(name: "status") String? status,
    @JsonKey(name: "paymentId") dynamic paymentId,
    @JsonKey(name: "eventId") String? eventId,
    @JsonKey(name: "pricePackageId") String? pricePackageId,
    @JsonKey(name: "pricePackage") PricePackage? pricePackage,
    @JsonKey(name: "createdAt") DateTime? createdAt,
    @JsonKey(name: "updatedAt") DateTime? updatedAt,
    @JsonKey(name: "deletedAt") dynamic deletedAt,
    @JsonKey(name: "isPaid") bool? isPaid,
    @JsonKey(name: "paidAt") dynamic paidAt,
  }) = _SubscriptionDatum;

  factory SubscriptionDatum.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDatumFromJson(json);
}
