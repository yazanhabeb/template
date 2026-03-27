import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:hooks_riverpod/legacy.dart';

final authSessionProvider = StateProvider<AuthSession?>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return storage.getSession();
});

/// =============================
/// 🔹 NAVIGATOR KEY (مسموح global)
/// =============================
final navigatorKeyProvider = Provider<GlobalKey<NavigatorState>>((ref) {
  return GlobalKey<NavigatorState>();
});

/// =============================
/// 🔹 APP VARIABLES SERVICE 🔥
/// =============================
class AppVariablesService {
  final StorageService storage;

  AppVariablesService(this.storage);

  /// =============================
  /// 🔹 TOKEN
  /// =============================

  String? get token => storage.getSession()?.accessToken;

  Future<void> setToken(String? token) async {
    final current = storage.getSession();

    await storage.saveSession(
      AuthSession(
        accessToken: token,
        refreshToken: current?.refreshToken,
        user: current?.user,
      ),
    );
  }

  /// =============================
  /// 🔹 FCM TOKEN
  /// =============================

  String? get fcmToken => storage.storage.getValue('fcmToken');

  Future<void> setFcmToken(String? value) async {
    if (value == null) return;
    await storage.storage.setValue('fcmToken', value);
  }

  /// =============================
  /// 🔹 LOCALE
  /// =============================

  String get locale {
    final stored = storage.storage.getValue('currentLocale');

    if (stored != null) return stored;

    final deviceLang = Platform.localeName.substring(0, 2);

    const supported = ['en', 'ar'];

    return supported.contains(deviceLang) ? deviceLang : 'en';
  }

  Future<void> setLocale(String locale) async {
    await storage.storage.setValue('currentLocale', locale);
  }
}

/// =============================
/// 🔹 PROVIDERS 🔥
/// =============================

final appVariablesProvider = Provider<AppVariablesService>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return AppVariablesService(storage);
});

/// =============================
/// 🔹 OPTIONAL: SHORTCUT PROVIDERS
/// =============================

final tokenProvider = Provider<String?>((ref) {
  return ref.watch(appVariablesProvider).token;
});

final localeProvider = Provider<String>((ref) {
  return ref.watch(appVariablesProvider).locale;
});
