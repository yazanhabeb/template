import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:hooks_riverpod/legacy.dart';

/// =============================
/// 🔹 LANGUAGE NOTIFIER
/// =============================
class LanguageNotifier extends StateNotifier<Locale> {
  final StorageService storage;

  LanguageNotifier(this.storage) : super(const Locale('en')) {
    _init();
  }

  static const _key = 'app.language';
  static const _supported = ['en', 'ar'];

  Future<void> _init() async {
    try {
      final saved = storage.storage.getValue(_key);

      if (saved != null && _supported.contains(saved)) {
        state = Locale(saved);
        return;
      }

      final deviceLang = Platform.localeName.substring(0, 2);

      state = _supported.contains(deviceLang)
          ? Locale(deviceLang)
          : const Locale('en');
    } catch (_) {
      state = const Locale('en');
    }
  }

  Future<void> setLanguage(String code) async {
    if (!_supported.contains(code)) return;

    try {
      await storage.storage.setValue(_key, code);
      state = Locale(code);
    } catch (e) {
      debugPrint('Language change error: $e');
    }
  }

  bool get isArabic => state.languageCode == 'ar';
  bool get isEnglish => state.languageCode == 'en';
}

/// =============================
/// 🔹 PROVIDERS 🔥
/// =============================
final languageProvider =
    StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return LanguageNotifier(storage);
});

/// =============================
/// 🔹 SHORTCUTS (OPTIONAL)
/// =============================

final isArabicProvider = Provider<bool>((ref) {
  return ref.watch(languageProvider).languageCode == 'ar';
});

final isEnglishProvider = Provider<bool>((ref) {
  return ref.watch(languageProvider).languageCode == 'en';
});