import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart' show Gap;

class TransactionItemWidget extends StatelessWidget {
  final TransactionItem transaction;

  const TransactionItemWidget({
    super.key,
    required this.transaction,
  });

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
      case 'paid':
      case 'success':
        return AppColors.green05;
      case 'pending':
        return AppColors.yellow1;
      case 'failed':
        return AppColors.red;
      default:
        return AppColors.white;
    }
  }

  String _getAmountText(double? amount) {
    if (amount == null) return '\$0';
    final String sign = amount >= 0 ? '+' : '-';
    return '$sign \$${amount.abs().toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    final Color statusColor = _getStatusColor(transaction.status);
    final String statusText = (transaction.status ?? 'UNKNOWN').toUpperCase();
    final String amountText = _getAmountText(transaction.amount);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Transaction ${transaction.id ?? ''}',
                        style: AppTextStyles.s14w400
                            .copyWith(color: AppColors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Gap(8.w),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.fieldBackground,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      child: Text(
                        statusText,
                        style:
                            AppTextStyles.s12w600.copyWith(color: statusColor),
                      ),
                    ),
                  ],
                ),
                Gap(4.h),
                Text(
                  '${transaction.type ?? ''} • ${transaction.createdAt ?? ''}',
                  style:
                      AppTextStyles.s12w400.copyWith(color: AppColors.white70),
                ),
              ],
            ),
          ),
          Text(
            amountText +(transaction.currency??'' ) ,
            style: AppTextStyles.s12w600.copyWith(
              color: (transaction.amount ?? 0) >= 0
                  ? AppColors.green05
                  : AppColors.red,
            ),
          ),
        ],
      ),
    );
  }
}
