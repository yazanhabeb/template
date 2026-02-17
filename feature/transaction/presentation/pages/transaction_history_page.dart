import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';
import 'package:app_name/feature/transaction/presentation/providers/transaction_history_provider.dart';
import 'package:app_name/feature/transaction/presentation/widgets/transaction_item_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import '../../../../core/theme/app_colors.dart';

@immutable
class TransactionHistoryPage extends ConsumerWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.transactionhistory,
        ),
        backgroundColor: AppColors.bgDark,
        body: ApplyProviderListWidget(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          itemBuilder: (context, index, model) {
            final TransactionItem transaction = model as TransactionItem;
            return TransactionItemWidget(transaction: transaction);
          },
          separatorBuilder: (context, index) => const Divider(
            color: AppColors.borderWhite20,
            height: 1,
            indent: 20,
            endIndent: 20,
          ),
          getLoaderModel: () => const TransactionItem(),
          asyncValue: ref.watch(transactionHistoryProvider),
          onScrollEnd: () =>
              ref.read(transactionHistoryProvider.notifier).loadNext(),
          retryCallback: () => ref.refresh(transactionHistoryProvider.future),
          onRefresh: () => ref.refresh(transactionHistoryProvider.future),
        ),
      ),
    );
  }
}
