import 'package:app_name/core/models/transaction_data.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart' show Gap;

class TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionItem({
    super.key,
    required this.transaction,
  });

 //color status transaction
  Color _getStatusColor(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.completed:
        return AppColors.green05;       
      case TransactionStatus.pending:
        return AppColors.yellow1;
      case TransactionStatus.failed:
        return AppColors.red;
      default:
        return AppColors.white;
    }
  }

  //    get amount
  String _getAmountText(double amount) {
    final String sign = amount >= 0 ? '+' : '-';
         
    return '$sign \$${amount.abs().toStringAsFixed(0)}'; 
  }

  @override
  Widget build(BuildContext context) {
    final Color statusColor = _getStatusColor(transaction.status);
    final String statusText = transaction.status.name.toUpperCase();
    final String amountText = _getAmountText(transaction.amount);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //    (ID, Date, Type)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // رقم المعاملة والحالة
              Row(
                children: [
                  Text(
                    'Transaction ${transaction.id}', //  Transaction #1234
                    style: AppTextStyles.s14w400.copyWith(color: AppColors.white),
                  ),
                  Gap(8.w),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.fieldBackground,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    child: Text(
                      statusText,
                      style: AppTextStyles.s12w600.copyWith(color: statusColor),
                    ),
                  ),
                ],
              ),
              
              Gap(4.h),
              
              // type & time transaction  
              Text(
                '${transaction.type} • ${transaction.date}',
                style: AppTextStyles.s12w400.copyWith(color: AppColors.white70),
              ),
            ],
          ),

          //  amount+ color
          Text(
            amountText,
            // تحديد اللون بناءً على الإيداع (+) أو السحب (-)
            style: AppTextStyles.s12w600.copyWith(
              color: transaction.amount >= 0 ? AppColors.green05 : AppColors.red,
            ),
          ),
        ],
      ),
    );
  }
}