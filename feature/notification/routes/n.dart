import 'package:app_name/feature/notification/presentation/pages/notification_list_page.dart';
import 'package:app_name/route/app_router.dart';
import 'package:go_router/go_router.dart';

class NotificationRoutes implements RouteModule {
  @override
  List<GoRoute> get routes => [
        GoRoute(
          path: '/notification',
          builder: (_, __) => const NotificationListPage(),
        ),
      ];
}