// To parse this JSON data, do
//
//     final authResponseModel = authResponseModelFromJson(jsonString);

import 'package:app_name/core/models/core_models/general_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'auth_response_model.freezed.dart';
part 'auth_response_model.g.dart';

AuthResponseModel authResponseModelFromJson(str) =>
    AuthResponseModel.fromJson(str);

UserModel? _userFromJson(dynamic json) {
  if (json == null) return null;
  final userData =
      json['client'] ?? json['user'] ?? json['biometricUser'] ?? json;
  return userData == null
      ? null
      : UserModel.fromJson(userData as Map<String, dynamic>);
}

String authResponseModelToJson(AuthResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class AuthResponseModel extends GeneralResponseModel with _$AuthResponseModel {
  
    const AuthResponseModel._();

  const factory AuthResponseModel({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "code") int? code,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "data") Data? data,
    @JsonKey(name: "errors") dynamic errors,
  }) = _AuthResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
}

@freezed
abstract class Data with _$Data {
  const factory Data({
    @JsonKey(fromJson: _userFromJson) UserModel? user,
    @JsonKey(name: "token") Token? token,
    @JsonKey(name: "exist") bool? exist,
    @JsonKey(name: "isLogin") bool? isLogin,
    @JsonKey(name: "registrationOptions")
    RegistrationOptions? registrationOptions,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
abstract class Token with _$Token {
  const factory Token({
    @JsonKey(name: "accessToken") String? accessToken,
    @JsonKey(name: "refreshToken") String? refreshToken,
    @JsonKey(name: "iss") String? iss,
    @JsonKey(name: "iat") int? iat,
    @JsonKey(name: "exp") int? exp,
    @JsonKey(name: "nbf") int? nbf,
  }) = _Token;

  factory Token.fromJson(Map<String, dynamic> json) => _$TokenFromJson(json);
}

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "email") String? email,
    @JsonKey(name: "phone") dynamic phone,
    @JsonKey(name: "icon") dynamic icon,
    @JsonKey(name: "active") bool? active,

    
    @JsonKey(name: "deviceName") dynamic deviceName,
    @JsonKey(name: "createdAt") DateTime? createdAt,
    @JsonKey(name: "updatedAt") DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

@freezed
abstract class RegistrationOptions with _$RegistrationOptions {
  const factory RegistrationOptions({
    @JsonKey(name: "challenge") String? challenge,
    @JsonKey(name: "rp") Rp? rp,
    @JsonKey(name: "user") User? user,
    @JsonKey(name: "pubKeyCredParams") List<PubKeyCredParam>? pubKeyCredParams,
    @JsonKey(name: "timeout") int? timeout,
    @JsonKey(name: "attestation") String? attestation,
    @JsonKey(name: "authenticatorSelection")
    AuthenticatorSelection? authenticatorSelection,
  }) = _RegistrationOptions;

  factory RegistrationOptions.fromJson(Map<String, dynamic> json) =>
      _$RegistrationOptionsFromJson(json);
}

@freezed
abstract class Rp with _$Rp {
  const factory Rp({
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "id") String? id,
  }) = _Rp;

  factory Rp.fromJson(Map<String, dynamic> json) => _$RpFromJson(json);
}

@freezed
abstract class User with _$User {
  const factory User({
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "displayName") String? displayName,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
abstract class PubKeyCredParam with _$PubKeyCredParam {
  const factory PubKeyCredParam({
    @JsonKey(name: "type") String? type,
    @JsonKey(name: "alg") int? alg,
  }) = _PubKeyCredParam;

  factory PubKeyCredParam.fromJson(Map<String, dynamic> json) =>
      _$PubKeyCredParamFromJson(json);
}

@freezed
abstract class AuthenticatorSelection with _$AuthenticatorSelection {
  const factory AuthenticatorSelection({
    @JsonKey(name: "authenticatorAttachment") String? authenticatorAttachment,
    @JsonKey(name: "userVerification") String? userVerification,
  }) = _AuthenticatorSelection;

  factory AuthenticatorSelection.fromJson(Map<String, dynamic> json) =>
      _$AuthenticatorSelectionFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "page") int? page,
    @JsonKey(name: "size") int? size,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}
