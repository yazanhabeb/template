import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:app_name/core/helper/storage_modul.dart';

import '../helper.dart';

class HelperFunc {
  static bool isAuth() => StorageOperationService.instance.isAuth();
/*
  static void logout() {
    _pref.remove(PrefsKeys.userInfo);
    _pref.remove(PrefsKeys.currentCountry);
    getIt<ApiClient>().resetHeader();

    AppVariables.navigatorKey.currentState?.pushNamedAndRemoveUntil(
      RouteName.splash,
      (route) => false,
    );
  }*/
  static const _chars =
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';

  static Random _rnd = Random();

  static String getRandomString(int length) =>
      String.fromCharCodes(Iterable.generate(
          length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  static bool isPhone(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide < 550 ? true : false;
  }

  static bool get isPlatformDesktop =>
      Platform.isLinux || Platform.isMacOS || Platform.isWindows;
}

extension MediaQuerySize on BuildContext {
  Size get sz => MediaQuery.of(this).size;
}
