import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/models/core_models/general_response_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/providers/response_model.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:app_name/feature/notification/data/models/notifications_params.dart';
import 'package:app_name/feature/notification/data/repositories/notification_repository_impl.dart';
import 'package:app_name/feature/notification/presentation/providers/notifications_store_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/theme/app_colors.dart';

/*

   scrollController.addListener(() {
      if (scrollController.offset ==
          scrollController.position.maxScrollExtent) {
        if (page != -1) {
          cubit.request(
              queryParameters: NotificationsResponseParams(
                  type: appType?.name ?? AppType.client.name,
                  base: PaginationParams(page: page)),
              paginated: true);
        }
      }
    });

*/

class NotificationListPage extends HookConsumerWidget {
  const NotificationListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final request = useMemoized(
      () => ({data, queryParameters}) => ref
          .read(notificationRepositoryProvider)
          .getNotifications(
            (queryParameters as NotificationsParams?) ?? NotificationsParams(),
          ),
    );

    /// 🔥 إطلاق الطلب أول مرة فقط
    useEffect(() {
      Future.microtask(() {
        final notifier = ref.read(generalAsyncProvider(request).notifier);
        if (ref.read(generalAsyncProvider(request)).value == null) {
          notifier.request();
        }
      });
      return null;
    }, []);

    return StatusbarWidget(
      child: Scaffold(
          appBar: const CustomAppBar(
            showBack: true,
            title: "Notifications",
          ),
          backgroundColor: AppColors.white,
          body: ResponseModel<NotificationResponseModel>(
            requestCallBack: request,
            onSuccess: (model) {
              ref
                  .read(notificationsStoreProvider.notifier)
                  .set(model.data ?? []);
            },
            skeletonModel: () => NotificationResponseFake.fake(),
            builder: (model) {
              final list = ref.watch(notificationsStoreProvider);

              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];

                  return ListTile(
                    title: Text(item.title ?? ''),

                    /// ❤️ favorite
                    trailing: IconButton(
                      icon: Icon(
                        item.isFavorite == true
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                      onPressed: () {
                        ref
                            .read(notificationsStoreProvider.notifier)
                            .toggleFavorite(item.id!);
                      },
                    ),
                  );
                },
              );
            },
          )),
    );
  }
}
