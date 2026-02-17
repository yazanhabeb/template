import 'dart:convert';
import 'dart:typed_data';
import 'package:device_info_plus/device_info_plus.dart';

class BiometricHelper {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  static String base64UrlToString(String base64Url) {
    String base64 = base64Url.replaceAll('-', '+').replaceAll('_', '/');
    switch (base64.length % 4) {
      case 2:
        base64 += '==';
        break;
      case 3:
        base64 += '=';
        break;
    }
    return base64;
  }

  static Uint8List base64UrlToBuffer(String base64Url) {
    try {
      String base64 = base64UrlToString(base64Url);
      return base64Decode(base64);
    } catch (e) {
      return Uint8List(0);
    }
  }

  static String bufferToBase64Url(List<int> buffer) {
    String base64 = base64Encode(buffer);
    return base64.replaceAll('+', '-').replaceAll('/', '_').replaceAll('=', '');
  }

  static Future<String> getDeviceFingerprint() async {
    try {
      final androidInfo = await _deviceInfo.androidInfo;
      final fingerprint = '${androidInfo.device}_${androidInfo.id}_${androidInfo.manufacturer}';
      return fingerprint;
    } catch (e) {
      return 'unknown_device_${DateTime.now().millisecondsSinceEpoch}';
    }
  }

  static Future<String> getDeviceInfo() async {
    try {
      final androidInfo = await _deviceInfo.androidInfo;
      return '${androidInfo.brand} ${androidInfo.model}';
    } catch (e) {
      return 'Unknown Device';
    }
  }
}
