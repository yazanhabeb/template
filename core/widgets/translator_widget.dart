import 'package:flutter/material.dart';

class AppTranslations {
  final String login = 'Login';
  final String email = 'Email';
  final String password = 'Password';
  final String enterValidEmail = 'Please enter a valid email';
  final String passwordLengthError = 'Password must be at least 6 characters';
  final String forgotPassword = 'Forgot Password?';
  final String dontHaveAccount = "Don't have an account?";
  final String signUp = 'Sign Up';
}

class TranslatorWidget extends StatelessWidget {
  final Widget Function(AppTranslations) builder;

  const TranslatorWidget({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return builder(AppTranslations());
  }
}