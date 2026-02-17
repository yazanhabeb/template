import 'package:flutter/material.dart';

extension StringExtentions on String? {
  toDouble() {
    try {
      return double.parse(this ?? '0');
    } catch (e) {
      return '0';
    }
  }

  String getFullUrl() {
    if (this?.startsWith('http') ?? false) {
      return this!;
    } else if (this?.contains('/') ?? false) {
      return this!;
    }
    return 'https://thikra.heliumcloud.co/api/client/media/${this ?? ''}';
  }

  toColor() {
    if (this == null || this!.isEmpty) {
      return Colors.black;
    }
    var hexStringColor = this;
    final buffer = StringBuffer();

    if (hexStringColor!.length == 6 || hexStringColor.length == 7) {
      buffer.write('ff');
      buffer.write(hexStringColor.replaceFirst("#", ""));
      return Color(int.parse(buffer.toString(), radix: 16));
    }
  }
}
