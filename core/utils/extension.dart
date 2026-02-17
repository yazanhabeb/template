 import 'package:flutter/material.dart';

import 'print.dart';

extension OrTrue on bool? {
  bool get orTrue => this ?? true;
  bool get orFalse => this ?? false;
}

extension OnString on String? {
  String get orEmpty => this ?? "";
  String get firstLetter =>
      this?.isNotEmpty == true ? this![0].toUpperCase() : "";
}
/*
extension FormDataExtension on FormData {
  stringify() {
    final body = {};
    for (var element in fields) {
      body.addAll({element.key: element.value});
    }
    for (var element in files) {
      body.addAll({element.key: element.value});
    }
    pr(body);
    return body;
  }
}
*/
extension FromJson on Map<String, dynamic> {
  int integer(String key) => (this[key] is int) ? this[key] : 0;
  num number(String key) => (this[key] is num) ? this[key] : 0;
  num? numberNullable(String key) => this[key] == null
      ? null
      : (this[key] is num)
          ? this[key]
          : 0;

  String string(String key) => (this[key] is String) ? this[key] : "";

  Map<String, dynamic> mapper(String key) =>
      (this[key] is Map<String, dynamic>) ? this[key] : {};

  List list(String key) => (this[key] is List) ? this[key] : [];
}

extension Utility on BuildContext {
  void nextEditableTextFocus() {
    do {
      FocusScope.of(this).nextFocus();
    } while (
        FocusScope.of(this).focusedChild?.context?.widget is! EditableText);
  }
}

extension ColorEx on Color {
  WidgetStateProperty<Color?> get materialColor =>
      MaterialStateProperty.all(this);
}
