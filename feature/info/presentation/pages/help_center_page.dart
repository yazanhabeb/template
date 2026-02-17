import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';
import 'package:app_name/feature/info/presentation/providers/faqs_provider.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/help_center_item_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import '../../../../core/theme/app_colors.dart';

@immutable
class HelpCenterPage extends ConsumerStatefulWidget {
  const HelpCenterPage({super.key});

  @override
  ConsumerState<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends ConsumerState<HelpCenterPage> {
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      fagsFilterProvider,
      (previous, next) {},
    );
    return StatusbarWidget(
      child: Scaffold(
          appBar: CustomAppBar(
            showBack: true,
            title: AppTextConstant.helpcenter,
          ),
          backgroundColor: AppColors.bgDark,
          body: Column(
            children: [
              // searsh field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: AppTextFormField(
                  onChanged: (value) {
                    ref.read(fagsFilterProvider.notifier).state = value!;
                    return null;
                  },
                  stringKey: Strings.searchfaq,
                  hintText: AppTextConstant.searthforhelp,
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              Expanded(
                child: ApplyProviderListWidget(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  itemBuilder: (context, index, model) {
                    final FaqItem faq = model as FaqItem;
                    return HelpCenterItem(faq: faq);
                  },
                  getLoaderModel: () => FaqItem(),
                  asyncValue: ref.watch(faqsProvider),
                  retryCallback: () => ref.refresh(faqsProvider.future),
                  onRefresh: () => ref.refresh(faqsProvider.future),
                ),
              ),
            ],
          )),
    );
  }
}
