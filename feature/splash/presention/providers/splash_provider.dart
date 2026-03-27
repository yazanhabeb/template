import 'package:app_name/core/auth/auth_state_provider.dart';
import 'package:app_name/core/enums/splash_destination.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final splashProvider = FutureProvider<SplashDestination>((ref) async {
  await Future.delayed(const Duration(seconds: 2));

  final authState = ref.read(appAuthStateProvider);

  if (authState == AppAuthState.authenticated) {
    return SplashDestination.home;
  } else {
    return SplashDestination.login;
  }
});
