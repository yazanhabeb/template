/*enum Status {
  success(status: 'success', color: Colors.lightGreen, textColor: Colors.green),
  failure(status: 'failure', color: Colors.lightBlue, textColor: Colors.blue),
  warning(status: 'warning', color: Colors.orange, textColor: Colors.white);

  const Status({
    required this.status,
    required this.color,
    required this.textColor,
  });

  final String status;
  final Color color;
  final Color textColor;

  String get displayName => status.toUpperCase();
  Color get fontColor => textColor;
  Color get bgColor => color;
}

class Status {
  final String status;
  final Color bgColor;

  const Status._(this.name, this.value);

  static const Status enumValue1 = Status._('Value 1', 1);
  static const Status enumValue2 = Status._('Value 2', 2);
  static const Status enumValue3 = Status._('Value 3', 3);

  static const List<Status> values = [
    enumValue1,
    enumValue2,
    enumValue3,
  ];

  static Status? valueOf(String status) {
    return values.firstWhere((enumValue) => enumValue.status == status, orElse: () => null);
  }
}
*/
import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:json_annotation/json_annotation.dart';

import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

class Utils {
  Utils._();

  static Future<String> getDeviceIdentifier() async {
    String deviceIdentifier = "unknown";
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceIdentifier = androidInfo.name + androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceIdentifier = iosInfo.name + (iosInfo.identifierForVendor ?? '');
    }

    return deviceIdentifier;
  }

  static String limitText({
    int startIndex = 0,
    required int length,
    required String value,
  }) {
    return value.length > length ? value.substring(startIndex, length) : value;
  }
}

enum UserType {
  @JsonValue(1)
  customer,
  @JsonValue(2)
  provider,
}

@JsonEnum(valueField: 'code')
enum StatusCodeEnhanced {
  success(200),
  movedPermanently(301),
  found(302),
  internalServerError(500);

  const StatusCodeEnhanced(this.code);
  final int code;
}
