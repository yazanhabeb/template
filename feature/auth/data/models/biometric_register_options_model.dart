import 'dart:convert';

class BiometricRegisterOptionsResponse {
  final String? challenge;
  final Map<String, dynamic>? rp;
  final Map<String, dynamic>? user;
  final List<dynamic>? pubKeyCredParams;
  final int? timeout;
  final String? attestation;
  final Map<String, dynamic>? authenticatorSelection;

  BiometricRegisterOptionsResponse({
    this.challenge,
    this.rp,
    this.user,
    this.pubKeyCredParams,
    this.timeout,
    this.attestation,
    this.authenticatorSelection,
  });

  factory BiometricRegisterOptionsResponse.fromJson(Map<String, dynamic> json) =>
      BiometricRegisterOptionsResponse(
        challenge: json['challenge']?.toString(),
        rp: json['rp'] is Map ? json['rp'] : null,
        user: json['user'] is Map ? json['user'] : null,
        pubKeyCredParams: json['pubKeyCredParams'] is List ? json['pubKeyCredParams'] : null,
        timeout: json['timeout']?.toInt(),
        attestation: json['attestation']?.toString(),
        authenticatorSelection: json['authenticatorSelection'] is Map ? json['authenticatorSelection'] : null,
      );

  Map<String, dynamic> toJson() => {
        'challenge': challenge,
        'rp': rp,
        'user': user,
        'pubKeyCredParams': pubKeyCredParams,
        'timeout': timeout,
        'attestation': attestation,
        'authenticatorSelection': authenticatorSelection,
      };
}

class BiometricRegisterOptions {
  final String? name;
  final String? email;
  final String? phone;
  final String? deviceId;

  BiometricRegisterOptions({
    this.name,
    this.email,
    this.phone,
    this.deviceId,
  });

  factory BiometricRegisterOptions.fromJson(Map<String, dynamic> json) =>
      BiometricRegisterOptions(
        name: json['name']?.toString(),
        email: json['email']?.toString(),
        phone: json['phone']?.toString(),
        deviceId: json['deviceId']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone': phone,
        'deviceId': deviceId,
      };
}

BiometricRegisterOptionsResponse biometricRegisterOptionsFromJson(  str) =>
    BiometricRegisterOptionsResponse.fromJson( str['data'] );

String biometricRegisterOptionsToJson(BiometricRegisterOptionsResponse data) =>
    json.encode(data.toJson());
