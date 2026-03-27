import 'package:app_name/gen/assets.gen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
 
 import 'base_error_widget.dart';

class NoDataWidget extends StatelessWidget {
  final String? message;

  const NoDataWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return BaseErrorWidget(
        title: message ?? 'It\'s Empty Here'.tr(),
        // subtitle: 'please_try_again_with_another'.tr(),
        icon: Assets.lotties.emptyBox.lottie());
  }
}
