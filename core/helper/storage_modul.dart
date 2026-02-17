import 'dart:developer';

import 'package:app_name/core/helper/core.dart';
import 'package:app_name/core/models/generic_data.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:elegant_notification/elegant_notification.dart';
import 'package:elegant_notification/resources/arrays.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:get_storage/get_storage.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

abstract class IStorage {
  getValue(key);
  setValue(key, value);
}
/*
final storageListenerProvider = StateProvider.family<>((ref) {
  Function? disposeListen;
disposeListen = GetStorage().listen((){
  
});
  return ;
});*/

class StorageOperationService {
  // Private constructor
  StorageOperationService._privateConstructor();

  // The single instance of the class
  static final StorageOperationService _instance =
      StorageOperationService._privateConstructor();

  // Public getter to access the instance
  static StorageOperationService get instance => _instance;

  setUserType(UserType item, {IStorage? provider}) {
    setValue(StorageKeys._instance.userType, item.index, provider: provider);
  }

  saveLang(Datum lang, {IStorage? provider}) {
    setValue(StorageKeys._instance.lang, lang.toJson(), provider: provider);
  }

  Datum? getLang({IStorage? provider}) {
    try {
      return Datum.fromJson(
          getValue(StorageKeys._instance.lang, provider: provider));
    } catch (e) {
      return const Datum(
          code: 'en',
          name: 'English',
          flag: IconModel(fileName: 'yz43h3e4C3euf82x9T.png'));
    }
  }

  saveCountry(Datum lang, {IStorage? provider}) {
    setValue(StorageKeys._instance.country, lang.toJson(), provider: provider);
  }

  Datum? getCountry({IStorage? provider}) {
    try {
      return Datum.fromJson(
          getValue(StorageKeys._instance.country, provider: provider));
    } catch (e) {
      return null;
    }
  }

  enableBiometrics({IStorage? provider}) {
    setValue(StorageKeys._instance.biometrics, true, provider: provider);
  }

  isBiometrics({IStorage? provider}) {
    return getValue(StorageKeys._instance.biometrics, provider: provider) ==
        true;
  }

  disableBiometrics({IStorage? provider}) {
    setValue(StorageKeys._instance.biometrics, false, provider: provider);
  }

  saveToken(token, {IStorage? provider}) {
    setValue(StorageKeys._instance.token, token, provider: provider);
  }

  saveRefreshToken(token, {IStorage? provider}) {
    setValue(StorageKeys._instance.refreshToken, token, provider: provider);
  }

  savePasscode(passcode, {IStorage? provider}) {
    setValue(StorageKeys._instance.passcode, passcode, provider: provider);
  }

  getPasscode({IStorage? provider}) {
    return getValue(StorageKeys._instance.passcode, provider: provider);
  }

  void logout({IStorage? provider}) {
    clearUserData();
    saveToken(null);
    saveRefreshToken(null);
  }

  bool isAuth({IStorage? provider}) {
    return getValue(StorageKeys._instance.token, provider: provider) != null;
  }

  String? getAuthToken({IStorage? provider}) {
    return getValue(StorageKeys._instance.token, provider: provider);
  }

  String? getRefreshToken({IStorage? provider}) {
    return getValue(StorageKeys._instance.refreshToken, provider: provider);
  }

  UserModel? getUserData({IStorage? provider}) {
    try {
      var result = getValue(StorageKeys._instance.userData, provider: provider);
      return (result is UserModel) ? result : UserModel.fromJson(result);
      // ignore: empty_catches
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  void setUserData(UserModel model, {IStorage? provider}) {
    setValue(StorageKeys._instance.userData, model.toJson(), provider: provider);
  }

  dynamic clearUserData({IStorage? provider}) {
    return setValue(StorageKeys._instance.userData, null, provider: provider);
  }

  UserType getUserType({IStorage? provider}) {
    return UserType.values[
        getValue(StorageKeys._instance.userType, provider: provider) ?? 0];
  }

  isCustomer() {
    return getUserType() == UserType.customer;
  }

  void doLogin(AuthResponseModel data, {Ref? ref}) {
    try {
      saveToken(data.data!.token!.accessToken);
      // ignore: empty_catches
    } catch (e) {}
    try {
      saveRefreshToken(data.data!.token!.refreshToken);
      // ignore: empty_catches
    } catch (e) {}
    //setUserType(data.userType == 2 ? UserType.provider : UserType.customer);
    try {
      setUserData(data.data!.user!);
      // ignore: empty_catches
    } catch (e) {}
    Future.delayed(Duration.zero, () {
      //ref?.read(updateFcmControllerProvider.notifier).doAction();
    });
  }

  getValue(key, {IStorage? provider}) {
    return (provider ?? GetStorageImpl._instance).getValue(key);
  }

  setValue(key, value, {IStorage? provider}) async {
    await (provider ?? GetStorageImpl._instance).setValue(key, value);
  }
}

class GetStorageImpl extends IStorage {
  // Private constructor
  GetStorageImpl._privateConstructor();

  // The single instance of the class
  static final GetStorageImpl _instance = GetStorageImpl._privateConstructor();

  // Public getter to access the instance
  static GetStorageImpl get instance => _instance;

  @override
  getValue(key) {
    return GetStorage().read(key);
  }

  @override
  setValue(key, value) async {
    await GetStorage().write(key, value);
  }
}

class StorageKeys {
  StorageKeys._privateConstructor();

  static final StorageKeys _instance = StorageKeys._privateConstructor();

  static StorageKeys get instance => _instance;
  String isNew = 'user.is.new';

  String biometrics = 'user.biometrics';
  String chatFlag = 'chat.flag';

  String passcode = 'user.passcode';
  String refreshToken = 'user.token.refresh';

  String token = 'user.token';
  String lang = 'user.lang';
  String country = 'user.country';
  String userData = 'user.data';

  String userType = 'user.type';
}

class UserSession {
  UserSession._privateConstructor();

  static final UserSession _instance = UserSession._privateConstructor();

  static UserSession get instance => _instance;

  String? userId;
  bool get isLoggedIn => userId != null;
}

class LazySingleton {
  LazySingleton._privateConstructor();

  static LazySingleton? _instance;

  static LazySingleton get instance {
    _instance ??= LazySingleton._privateConstructor();
    return _instance!;
  }

  String data = 'Initial Data';
}

class LazyToastSingleton {
  // Private constructor
  LazyToastSingleton._privateConstructor();

  // The single instance of the class
  static final LazyToastSingleton _instance =
      LazyToastSingleton._privateConstructor();

  // Public getter to access the instance
  static LazyToastSingleton get instance => _instance;
  showCustomToast(msg, context) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.error(
        message: msg,
      ),
      dismissType: DismissType.onTap,
      displayDuration: const Duration(seconds: 2),
      persistent: false,
    );
  }

  showSuccessCustomToast(msg, context) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.success(
        message: msg,
      ),
      dismissType: DismissType.onTap,
      displayDuration: const Duration(seconds: 2),
      persistent: false,
    );
  }

  error(msg, context) {
    ElegantNotification.error(
      width: 200.w,
      isDismissable: false,
      animationCurve: Curves.bounceOut,
      position: Alignment.topCenter,
      animation: AnimationType.fromTop,
      description: Text(msg),
      onDismiss: () {},
      onNotificationPressed: () {},
      shadow: BoxShadow(
        color: Colors.red.withOpacity(0.2),
        spreadRadius: 2,
        blurRadius: 5,
        offset: const Offset(0, 4),
      ),
    ).show(context);
  }

  String data = 'Initial Data';
}

class FavoriteFuns {
  FavoriteFuns._privateConstructor();

  static FavoriteFuns? _instance;

  static FavoriteFuns get instance {
    _instance ??= FavoriteFuns._privateConstructor();
    return _instance!;
  }

  requestFavorite() {}

  offerFavorite() {}

  String data = 'Initial Data';
}

class DataAuth {
  String? token;
  String? name;

  DataAuth({this.token, this.name});

  get user => null;

  factory DataAuth.fromJson(Map<String, dynamic> json) =>
      DataAuth(token: json['token'], name: json['name']);

  Map<String, dynamic> toJson() => {'token': token, 'name': name};
}
