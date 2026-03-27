import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:app_name/feature/auth/data/models/verify_code_request.dart';
import 'package:app_name/feature/auth/presentation/pages/login_option_page.dart';
import 'package:app_name/feature/auth/presentation/pages/login_by_phone_page.dart';
import 'package:app_name/feature/auth/presentation/pages/verify_phone_number_page.dart';

/// =============================
/// 🔹 ROUTE PATHS
/// =============================
class AuthPaths {
  static const login = '/login';
  static const loginWithPhone = '/login_with_phone';
  static const verifyPhone = '/verify_phone';
}

/// =============================
/// 🔹 AUTH ROUTES
/// =============================
class AuthRoutes implements RouteModule{

   @override
  List<GoRoute> get routes => [
        /// 🔐 Login Options
        GoRoute(
          path: AuthPaths.login,
          builder: (context, state) => const LoginOptionPage(),
        ),

        /// 📱 Login with phone
        GoRoute(
          path: AuthPaths.loginWithPhone,
          builder: (context, state) => const LoginByPhonePage(),
        ),

        /// 🔢 Verify phone
        GoRoute(
          path: AuthPaths.verifyPhone,
          builder: (context, state) {
            final extra = state.extra as VerifyPhoneParams;

            return VerifyPhoneNumberPage(
              phoneNumber: extra.phoneNumber,
              countryCode: extra.countryCode,
              title: extra.title,
              onRequest: extra.onRequest,
              onSuccess: extra.onSuccess, 
              apiRequest: extra.apiRequest,
            );
          },
        ),
      ];
}