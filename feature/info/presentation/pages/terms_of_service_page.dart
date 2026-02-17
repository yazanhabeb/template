import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/term_section_item_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/providers/signup_provider.dart';

@immutable
class TermOfServisce extends ConsumerWidget {
  TermOfServisce({super.key});
  final formKey = GlobalKey<FormState>();
  final List<Map<String, String>> termsSections = const [
    {
      'title': '1. Eligibility',
      'content': 'You must be at least 18 years old or the legal age of majority in your jurisdiction to host events or receive funds. Users under 18 may use the service only with parental or guardian consent.'
    },
    {
      'title': '2. Service Overview',
      'content': 'Our Service allows hosts to create events, invite guests, collect photos/videos, manage event uploads, change event settings, offer gift options, and approve print orders. Guests can order prints via QR code or link, upload media, order prints, and send gifts where available.'
    },
    {
      'title': '3. Account Registration',
      'content': 'You are required to register an account and update information. You are responsible for maintaining the confidentiality of your login credentials.'
    },
    {
      'title': '4. Event Content & Media',
      'content': 'You retain ownership of the media you upload but grant us a non-exclusive, worldwide, royalty-free license to store, display, and share it as part of the Service. Hosts may enable media moderation, meaning uploads will appear in the event album after host approval.'
    },
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
   
    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.termsofservice,
        ),
        backgroundColor: AppColors.bgDark,
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          children: [
            Text(AppTextConstant.termsofservice,style: AppTextStyles.s24w600.copyWith(color: AppColors.white),),
            Gap(10.h),
            Text(
            AppTextConstant.effectiveDate,
            style: AppTextStyles.s12w400.copyWith(color: AppColors.white50),
          ),
          Text(
            AppTextConstant.lastupdated,
            style: AppTextStyles.s12w400.copyWith(color: AppColors.white50),
          ),
          Gap(16.h),
          
          // مقدمة الشروط
          Text(
            'Welcome to [App Name] (“we,” “our,” or “us”). These Terms of Service (“Terms”) govern your access to and use of our mobile application, website, and related services (collectively, the “Service”).',
            style: AppTextStyles.s14w400.copyWith(color: AppColors.white70, height: 1.5),
          ),
          Gap(16.h),
          
          // رسالة الموافقة
          Text(
            'By using our Service, you agree to these Terms. If you do not agree, please do not use the Service.',
            style: AppTextStyles.s14w400.copyWith(color: AppColors.white, height: 1.5),
          ),
          Gap(24.h),
          ...List.generate(
            termsSections.length,
            (index) {
              final term = termsSections[index];
              return TermSectionItem(
                title: term['title']!,
                content: term['content']!,
              );
            },
          ),
          ],
        )
      ),
    );
  }
}
