import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final loginPhoneFormProvider =
    NotifierProvider.autoDispose<LoginPhoneFormNotifier, LoginPhoneFormState>(
  LoginPhoneFormNotifier.new,
);

class LoginPhoneFormNotifier extends Notifier<LoginPhoneFormState> {
  @override
  LoginPhoneFormState build() => const LoginPhoneFormState();

  Timer? _debounce;

 

  /// 🔥 set phone
  void setPhone(String value) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (value.length < 8) {
        state = state.copyWith(
          error: "رقم غير صحيح",
          phone: value,
          isValid: false,
        );
      } else {
        state = state.copyWith(
          error: null,
          phone: value,
          isValid: true,
        );
      }
    });
  }

  void setCountryCode(String code) {
    state = state.copyWith(countryCode: code);
  }

  /// 🔥 full phone
  String get fullPhone => '${state.countryCode}${state.phone}';
}

class LoginPhoneFormState {
  final String phone;
  final String countryCode;
  final String? error;
  final bool isValid;

  const LoginPhoneFormState({
    this.phone = '',
    this.countryCode = '+971',
    this.error,
    this.isValid = false,
  });

  LoginPhoneFormState copyWith({
    String? phone,
    String? countryCode,
    String? error,
    bool? isValid,
  }) {
    return LoginPhoneFormState(
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      error: error,
      isValid: isValid ?? this.isValid,
    );
  }
}
