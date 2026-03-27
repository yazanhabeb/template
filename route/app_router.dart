import 'package:app_name/feature/auth/routes/auth_routes.dart';
import 'package:app_name/feature/notification/routes/n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app_name/feature/splash/presention/pages/splash_page.dart';
import 'package:app_name/core/shared_widgets/my_widgets/webview_page.dart';
class WebViewParams {
  final String url;
  final String title;

  const WebViewParams({
    required this.url,
    this.title = '',
  });
}
class CoreRoutes implements RouteModule {
  @override
  List<GoRoute> get routes => [
        GoRoute(
          path: '/',
          builder: (_, __) => const SplashPage(),
        ),
        GoRoute(
          path: '/webview',
          builder: (context, state) {
            final extra = state.extra as WebViewParams;

            return WebViewPage(
              url: extra.url,
              title: extra.title,
            );
          },
        ),
      ];
}
 abstract class RouteModule {
  List<GoRoute> get routes;
}
abstract class AppRoute<T> {
  String get path;

  Widget build(BuildContext context, T args);

  void push(BuildContext context, T args) {
    context.push(path, extra: args);
  }

  void go(BuildContext context, T args) {
    context.go(path, extra: args);
  }
}

final routeModulesProvider = Provider<List<RouteModule>>((ref) {
  return [
    CoreRoutes(),
    
    NotificationRoutes(),

    /// 🔥 plug & play
    AuthRoutes(),
  ];
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final modules = ref.watch(routeModulesProvider);

  final routes = modules.expand((e) => e.routes).toList();

  return GoRouter(
    debugLogDiagnostics: true,
    routes: routes,
    navigatorKey: ref.read(navigatorKeyProvider )
  );
});

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String loginWithEmail = '/login_with_email';
  static const String loginWithPhone = '/login_with_phone';

  static const String verifyphonenumber = '/verify_phone_number';

  static const String notification = '/notification';

  static const String webview = '/webview';
}
final navigatorKeyProvider = Provider((ref) => GlobalKey<NavigatorState>());

