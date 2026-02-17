import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:app_name/core/helper/storage_modul.dart';

import '../helper.dart';

class AppVariables {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static String? get token => StorageOperationService.instance.getAuthToken();

  static set token(String? token) =>
      token == null ? null : StorageOperationService.instance.saveToken(token);

  static String? get fcmToken =>
      StorageOperationService.instance.getValue('fcmToken');

  static set fcmToken(String? fcmToken) => fcmToken == null
      ? null
      : StorageOperationService.instance.setValue('fcmToken', fcmToken);
/*
  static UserModel? get user {
    if (!_pref.containsKey(PrefsKeys.userInfo)) return null;
    return UserModel.fromJson(
      jsonDecode(_pref.getString(PrefsKeys.userInfo)!),
    );
  }

  static set user(UserModel? user) {
    if (user == null) return;
    _pref.setString(
      PrefsKeys.userInfo,
      jsonEncode(user.toJson()),
    );
  }

  static AddressModel? get address {
    if (!_pref.containsKey(PrefsKeys.userAddress)) return null;
    return AddressModel.fromJson(
      jsonDecode(_pref.getString(PrefsKeys.userAddress)!),
    );
  }

  static set address(AddressModel? address) {
    if (address == null) return;
    _pref.setString(
      PrefsKeys.userAddress,
      jsonEncode(address.toJson()),
    );
  }*/

  static String get locale =>
      StorageOperationService.instance.getValue('currentLocale') ??
      (!([
        'en',
        'ar',
        // ignore: collection_methods_unrelated_type
      ].contains(Platform.localeName.substring(0, 2)))
          ? "en"
          : Platform.localeName.substring(0, 2));

  static set locale(String locale) =>
      StorageOperationService.instance.setValue('currentLocale', locale);
}
