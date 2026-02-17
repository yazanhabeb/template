import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();

  late GlobalKey<NavigatorState> navigatorKey;

  NavigationService._internal() {
    navigatorKey = GlobalKey<NavigatorState>();
  }

  factory NavigationService() {
    return _instance;
  }

  NavigatorState? get navigatorState => navigatorKey.currentState;

  Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    return navigatorState?.pushNamed(routeName, arguments: arguments) ??
        Future.value();
  }

  void pop({dynamic result}) {
    navigatorState?.pop(result);

   }
  void go({dynamic result}) {
      navigatorKey.currentState!.overlay!.context.go(AppRoutes.login);
  }
  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments}) {
    return navigatorState?.pushReplacementNamed(routeName,
            arguments: arguments) ??
        Future.value();
  }

  void pushNamedAndRemoveUntil(String routeName, RoutePredicate predicate,
      {Object? arguments}) {
    navigatorState?.pushNamedAndRemoveUntil(routeName, predicate,
        arguments: arguments);
  }

  void popUntil(RoutePredicate predicate) {
    navigatorState?.popUntil(predicate);
  }
}
