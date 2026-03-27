// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthResponseModel _$AuthResponseModelFromJson(Map<String, dynamic> json) =>
    _AuthResponseModel(
      success: json['success'] as bool?,
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      meta: json['meta'] == null
          ? null
          : Meta.fromJson(json['meta'] as Map<String, dynamic>),
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errors: json['errors'],
    );

Map<String, dynamic> _$AuthResponseModelToJson(_AuthResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'meta': instance.meta,
      'data': instance.data,
      'errors': instance.errors,
    };

_Data _$DataFromJson(Map<String, dynamic> json) => _Data(
      user: _userFromJson(json['user']),
      token: json['token'] == null
          ? null
          : Token.fromJson(json['token'] as Map<String, dynamic>),
      exist: json['exist'] as bool?,
      isLogin: json['isLogin'] as bool?,
      registrationOptions: json['registrationOptions'] == null
          ? null
          : RegistrationOptions.fromJson(
              json['registrationOptions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataToJson(_Data instance) => <String, dynamic>{
      'user': instance.user,
      'token': instance.token,
      'exist': instance.exist,
      'isLogin': instance.isLogin,
      'registrationOptions': instance.registrationOptions,
    };

_Token _$TokenFromJson(Map<String, dynamic> json) => _Token(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      iss: json['iss'] as String?,
      iat: (json['iat'] as num?)?.toInt(),
      exp: (json['exp'] as num?)?.toInt(),
      nbf: (json['nbf'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TokenToJson(_Token instance) => <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'iss': instance.iss,
      'iat': instance.iat,
      'exp': instance.exp,
      'nbf': instance.nbf,
    };

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'],
      icon: json['icon'],
      active: json['active'] as bool?,
      deviceName: json['deviceName'],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'icon': instance.icon,
      'active': instance.active,
      'deviceName': instance.deviceName,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_RegistrationOptions _$RegistrationOptionsFromJson(Map<String, dynamic> json) =>
    _RegistrationOptions(
      challenge: json['challenge'] as String?,
      rp: json['rp'] == null
          ? null
          : Rp.fromJson(json['rp'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      pubKeyCredParams: (json['pubKeyCredParams'] as List<dynamic>?)
          ?.map((e) => PubKeyCredParam.fromJson(e as Map<String, dynamic>))
          .toList(),
      timeout: (json['timeout'] as num?)?.toInt(),
      attestation: json['attestation'] as String?,
      authenticatorSelection: json['authenticatorSelection'] == null
          ? null
          : AuthenticatorSelection.fromJson(
              json['authenticatorSelection'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegistrationOptionsToJson(
        _RegistrationOptions instance) =>
    <String, dynamic>{
      'challenge': instance.challenge,
      'rp': instance.rp,
      'user': instance.user,
      'pubKeyCredParams': instance.pubKeyCredParams,
      'timeout': instance.timeout,
      'attestation': instance.attestation,
      'authenticatorSelection': instance.authenticatorSelection,
    };

_Rp _$RpFromJson(Map<String, dynamic> json) => _Rp(
      name: json['name'] as String?,
      id: json['id'] as String?,
    );

Map<String, dynamic> _$RpToJson(_Rp instance) => <String, dynamic>{
      'name': instance.name,
      'id': instance.id,
    };

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      id: json['id'] as String?,
      name: json['name'] as String?,
      displayName: json['displayName'] as String?,
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'displayName': instance.displayName,
    };

_PubKeyCredParam _$PubKeyCredParamFromJson(Map<String, dynamic> json) =>
    _PubKeyCredParam(
      type: json['type'] as String?,
      alg: (json['alg'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PubKeyCredParamToJson(_PubKeyCredParam instance) =>
    <String, dynamic>{
      'type': instance.type,
      'alg': instance.alg,
    };

_AuthenticatorSelection _$AuthenticatorSelectionFromJson(
        Map<String, dynamic> json) =>
    _AuthenticatorSelection(
      authenticatorAttachment: json['authenticatorAttachment'] as String?,
      userVerification: json['userVerification'] as String?,
    );

Map<String, dynamic> _$AuthenticatorSelectionToJson(
        _AuthenticatorSelection instance) =>
    <String, dynamic>{
      'authenticatorAttachment': instance.authenticatorAttachment,
      'userVerification': instance.userVerification,
    };

_Meta _$MetaFromJson(Map<String, dynamic> json) => _Meta(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MetaToJson(_Meta instance) => <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
    };
