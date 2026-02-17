import 'dart:convert';

class BiometricLoginOptionsResponse {
  final String? challenge;
  final String? rpId;
  final int? timeout;
  final String? userVerification;
  final List<dynamic>? allowCredentials;

  BiometricLoginOptionsResponse({
    this.challenge,
    this.rpId,
    this.timeout,
    this.userVerification,
    this.allowCredentials,
  });

  factory BiometricLoginOptionsResponse.fromJson(Map<String, dynamic> json) =>
      BiometricLoginOptionsResponse(
        challenge: json['challenge']?.toString(),
        rpId: json['rpId']?.toString(),
        timeout: json['timeout']?.toInt(),
        userVerification: json['userVerification']?.toString(),
        allowCredentials: json['allowCredentials'] is List ?
         json['allowCredentials'] : null,
      );

  Map<String, dynamic> toJson() => {
        'challenge': challenge,
        'rpId': rpId,
        'timeout': timeout,
        'userVerification': userVerification,
        'allowCredentials': allowCredentials,
      };
}

class BiometricLoginOptions {
  final String? deviceId;
  final String? identifier;

  BiometricLoginOptions({
    this.deviceId,
    this.identifier,
  });

  factory BiometricLoginOptions.fromJson(Map<String, dynamic> json) =>
      BiometricLoginOptions(
        deviceId: json['deviceId']?.toString(),
        identifier: json['identifier']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'deviceId': deviceId,
        'identifier': identifier,
      };
}

BiometricLoginOptionsResponse biometricLoginOptionsFromJson(  str) =>
    BiometricLoginOptionsResponse.fromJson( str['data']);

String biometricLoginOptionsToJson(BiometricLoginOptionsResponse data) =>
    json.encode(data.toJson());
