import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

/// =============================
/// 🔹 STORAGE INTERFACE
/// =============================
abstract class IStorage {
  dynamic getValue(String key);
  Future<void> setValue(String key, dynamic value);
}

/// =============================
/// 🔹 GET STORAGE IMPLEMENTATION
/// =============================
class GetStorageImpl implements IStorage {
  final GetStorage _box;

  GetStorageImpl(this._box);

  @override
  getValue(String key) => _box.read(key);

  @override
  Future<void> setValue(String key, value) async {
    await _box.write(key, value);
  }
}

/// =============================
/// 🔹 STORAGE KEYS
/// =============================
class StorageKeys {
  static const token = 'user.token';
  static const refreshToken = 'user.token.refresh';
  static const userData = 'user.data';
  static const biometrics = 'user.biometrics';
  static const passcode = 'user.passcode';
  static const userType = 'user.type';
}

/// =============================
/// 🔹 AUTH SESSION (CORE MODEL)
/// =============================
class AuthSession {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;

  AuthSession({
    this.accessToken,
    this.refreshToken,
    this.user,
  });
}

/// =============================
/// 🔹 STORAGE SERVICE (CLEAN ✅)
/// =============================
class StorageService {
  final IStorage storage;

  StorageService(this.storage);

  /// =============================
  /// 🔹 SESSION
  /// =============================

  Future<void> saveSession(AuthSession session) async {
    await storage.setValue(StorageKeys.token, session.accessToken);
    await storage.setValue(StorageKeys.refreshToken, session.refreshToken);

    if (session.user != null) {
      await storage.setValue(StorageKeys.userData, session.user);
    }
  }

  AuthSession? getSession() {
    try {
      final token = storage.getValue(StorageKeys.token);
      final refresh = storage.getValue(StorageKeys.refreshToken);
      final user = storage.getValue(StorageKeys.userData);

      if (token == null && refresh == null) return null;

      return AuthSession(
        accessToken: token,
        refreshToken: refresh,
        user: user,
      );
    } catch (e) {
      log('getSession error: $e');
      return null;
    }
  }

  Future<void> clearSession() async {
    await storage.setValue(StorageKeys.token, null);
    await storage.setValue(StorageKeys.refreshToken, null);
    await storage.setValue(StorageKeys.userData, null);
  }

  bool isLoggedIn() {
    return storage.getValue(StorageKeys.token) != null;
  }

  /// =============================
  /// 🔹 BIOMETRICS
  /// =============================

  Future<void> enableBiometrics() async {
    await storage.setValue(StorageKeys.biometrics, true);
  }

  Future<void> disableBiometrics() async {
    await storage.setValue(StorageKeys.biometrics, false);
  }

  bool isBiometricsEnabled() {
    return storage.getValue(StorageKeys.biometrics) == true;
  }

  /// =============================
  /// 🔹 PASSCODE
  /// =============================

  Future<void> savePasscode(String passcode) async {
    await storage.setValue(StorageKeys.passcode, passcode);
  }

  String? getPasscode() {
    return storage.getValue(StorageKeys.passcode);
  }

  /// =============================
  /// 🔹 RAW USER ACCESS (Feature handles model)
  /// =============================

  Map<String, dynamic>? getUserRaw() {
    return storage.getValue(StorageKeys.userData);
  }

  Future<void> setUserRaw(Map<String, dynamic>? json) async {
    await storage.setValue(StorageKeys.userData, json);
  }
}

/// =============================
/// 🔹 RIVERPOD PROVIDERS 🔥
/// =============================

final storageBoxProvider = Provider<GetStorage>((ref) {
  return GetStorage();
});

final storageProvider = Provider<IStorage>((ref) {
  final box = ref.watch(storageBoxProvider);
  return GetStorageImpl(box);
});

final storageServiceProvider = Provider<StorageService>((ref) {
  final storage = ref.watch(storageProvider);
  return StorageService(storage);
});

/// =============================
/// 🔹 AUTH STATE ABSTRACTION 🔥
/// =============================

abstract class AuthState {
  bool get isLoggedIn;
}

/// fallback (في حال auth plugin غير موجود)
class NoAuthState implements AuthState {
  @override
  bool get isLoggedIn => false;
}

final authStateProvider = Provider<AuthState>((ref) {
  return NoAuthState();
});

/// =============================
/// 🔹 OPTIONAL: SYSTEM UI HELPER
/// =============================
class SystemUiHelper {
  static void setStatusBar(Color color) {
    final isDark =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: color,
        statusBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness:
            isDark ? Brightness.dark : Brightness.light,
      ),
    );
  }
}