import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart'
    as model;
import 'package:app_name/feature/chat/presentation/providers/messages_provider.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/messages_item_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/shared_widgets/other_widgets/list_view.dart';

class MessagesPage extends ConsumerWidget {
  final String eventId;
  const MessagesPage({super.key, required this.eventId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messagesAsync = ref.watch(messagesProvider(eventId));

    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.messages,
        ),
        backgroundColor: AppColors.bgDark,
        body: ApplyProviderListWidget(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          asyncValue: messagesAsync,
          onRefresh: () => ref.refresh(messagesProvider(eventId).future),
          retryCallback: () => ref.refresh(messagesProvider(eventId).future),
          onScrollEnd: () =>
              ref.read(messagesProvider(eventId).notifier).loadNext(),
          getLoaderModel: () => const model.MessageItem(),
          itemBuilder: (context, index, data) {
            final message = data as model.MessageItem;
            return MessageItem(message: message);
          },
        ),
      ),
    );
  }
}
