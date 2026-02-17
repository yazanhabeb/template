import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
 
extension RangeValuesUtils on RangeValues {
  String get priceRange =>
      // ignore: prefer_interpolation_to_compose_strings
      start.toInt().toString() +
      " " +
      'S.P'.tr() +
      '  -  ' +
      end.toInt().toString() +
      " " +
      'S.P'.tr();
  RangeValues toInt() =>
      RangeValues(start.truncateToDouble(), end.truncateToDouble());
}
