import 'dart:convert';

class BiometricRegisterVerifyRequest {
  final String? id;
  final String? rawId;
  final String? type;
  final Map<String, dynamic>? response;
  final String? userId;
  final String? deviceId;
  final String? deviceName;

  BiometricRegisterVerifyRequest({
    this.id,
    this.rawId,
    this.type,
    this.response,
    this.userId,
    this.deviceId,
    this.deviceName,
  });

  factory BiometricRegisterVerifyRequest.fromJson(Map<String, dynamic> json) =>
      BiometricRegisterVerifyRequest(
        id: json['id']?.toString(),
        rawId: json['rawId']?.toString(),
        type: json['type']?.toString(),
        response: json['response'] is Map ? json['response'] : null,
        userId: json['userId']?.toString(),
        deviceId: json['deviceId']?.toString(),
        deviceName: json['deviceName']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'rawId': rawId,
        'type': type,
        'response': response,
        'userId': userId,
        'deviceId': deviceId,
        'deviceName': deviceName,
      };
}

class BiometricLoginVerifyRequest {
  final String? id;
  final String? rawId;
  final String? type;
  final Map<String, dynamic>? response;
  final String? deviceId;

  BiometricLoginVerifyRequest({
    this.id,
    this.rawId,
    this.type,
    this.response,
    this.deviceId,
  });

  factory BiometricLoginVerifyRequest.fromJson(Map<String, dynamic> json) =>
      BiometricLoginVerifyRequest(
        id: json['id']?.toString(),
        rawId: json['rawId']?.toString(),
        type: json['type']?.toString(),
        response: json['response'] is Map ? json['response'] : null,
        deviceId: json['deviceId']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'rawId': rawId,
        'type': type,
        'response': response,
        'deviceId': deviceId,
      };
}

 