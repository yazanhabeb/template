import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/helper/storage_modul.dart';

final languageProvider =
    StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  return LanguageNotifier();
});

class LanguageNotifier extends StateNotifier<Locale> {
  LanguageNotifier() : super(const Locale('en')) {
    _initializeLanguage();
  }

  Future<void> _initializeLanguage() async {
    try {
      final savedLang =
          StorageOperationService.instance.getValue('app.language');
      if (savedLang != null && (savedLang == 'en' || savedLang == 'ar')) {
        state = Locale(savedLang);
      } else {
        state = const Locale('en');
      }
    } catch (e) {
      state = const Locale('en');
    }
  }

  Future<void> setLanguage(String languageCode) async {
    try {
      await StorageOperationService.instance
          .setValue('app.language', languageCode);
      final newLocale = Locale(languageCode);
      state = newLocale;
    } catch (e) {
      debugPrint('Error changing language: $e');
    }
  }

  bool isArabic() => state.languageCode == 'ar';
  bool isEnglish() => state.languageCode == 'en';
}
