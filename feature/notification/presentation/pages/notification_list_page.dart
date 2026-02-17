import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:app_name/feature/notification/presentation/providers/notifications_provider.dart';
import 'package:app_name/feature/notification/presentation/widgets/notification_item_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import '../../../../core/theme/app_colors.dart';

@immutable
class NotificationListPage extends ConsumerWidget {
  const NotificationListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StatusbarWidget(
      child: Scaffold(
        appBar: const CustomAppBar(
          showBack: true,
          title: "Notifications", // TODO: Add to AppTextConstant if needed
        ),
        backgroundColor: AppColors.bgDark,
        body: ApplyProviderListWidget(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          itemBuilder: (context, index, model) {
            final NotificationItem notification = model as NotificationItem;
            return NotificationItemWidget(notification: notification);
          },
          getLoaderModel: () => const NotificationItem(),
          asyncValue: ref.watch(notificationsProvider),
          retryCallback: () => ref.refresh(notificationsProvider.future),
          onRefresh: () => ref.refresh(notificationsProvider.future),
        ),
      ),
    );
  }
}
