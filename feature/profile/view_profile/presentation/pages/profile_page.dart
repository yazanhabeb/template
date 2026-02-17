import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/widgets/bottom_selection.dart';
import 'package:app_name/core/widgets/bottom_with_arrow.dart';
import 'package:app_name/core/widgets/bottom_with_switch.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/user_storage_provider.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/bottom_sheet_widget.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/profile_header_widget.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/profile_section_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../auth/data/models/auth_response_model.dart';
import '../../../../../core/data_state_model.dart';
import '../../../../auth/presentation/providers/signup_provider.dart';
import '../../../../auth/presentation/providers/logout_provider.dart';
import '../../../../../core/providers/language_provider.dart';
import '../../../../../core/providers/notification_permission_provider.dart';

@immutable
class ProfilePage extends ConsumerWidget {
  ProfilePage({super.key});
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      signupProvider.select((value) => value.isLoading),
    );

    final currentLanguage = ref.watch(languageProvider);

    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: false,
          title: AppTextConstant.profile,
          actions: [
            Consumer(
              builder: (_, WidgetRef ref, __) {
                final logoutLoading = ref.watch(
                  logoutProvider.select((value) => value.isLoading),
                );
                return BorderWidget(
                  width: 44.w,
                  height: 44.w,
                  onTap: logoutLoading
                      ? null
                      : () async {
                          await ref.read(logoutProvider.notifier).submit();
                          if (context.mounted) {
                            context.go(AppRoutes.login);
                          }
                        },
                  child: logoutLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Assets.icons.logoutIconSvg.svg(
                          width: 25.w, height: 25.w, matchTextDirection: true),
                );
              },
            )
          ],
        ),
        backgroundColor: AppColors.bgDark,
        body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ---------- Title ----------

                /////////personal profile///////////
                Consumer(
                  builder: (_, WidgetRef ref, __) {
                    var userData = ref.watch(userStorageProvider);
                    return ProfileHeader(
                      url: userData?.icon?.toString(),
                      userName: userData?.name ?? '',
                      userPhone: userData?.phone ?? '',
                      editButtonText: AppTextConstant.editprofile,
                      onEditPressed: () {
                        // Handle edit profile action
                      },
                    );
                  },
                ),
                ProfileSectionWidget(
                  sectionTitle: AppTextConstant.more,
                  items: [
                    BottomWithArrow(
                      onTap: () {
                        context.push(AppRoutes.media);
                      },
                      icon: Assets.icons.albumIcon.svg(),
                      title: AppTextConstant.media,
                    ),
                    BottomWithArrow(
                      onTap: () {
                        context.push(AppRoutes.gift);
                      },
                      title: AppTextConstant.gifts,
                      icon: Assets.icons.giftCardIcon.svg(),
                    ),
                  ],
                ),
                ProfileSectionWidget(
                  sectionTitle: AppTextConstant.accountPayment,
                  items: [
                    /*    BottomWithArrow(
                      onTap: () {},
                      title: 'Payment Methods',
                      icon: Assets.icons.creditCardIcon.svg(),
                    ),*/
                    BottomWithArrow(
                      onTap: () {
                        context.push(AppRoutes.transactionhes);
                      },
                      title: AppTextConstant.transactionhistory,
                      icon: Assets.icons.squareArrowDataTransferDiagonalIcon
                          .svg(),
                    ),
                  ],
                ),
                ProfileSectionWidget(
                  sectionTitle: AppTextConstant.appPreferences,
                  items: [
                    BottomWithArrow(
                      onTap: () {
                        showmodelsheet(
                            context: context,
                            sheetTitle: AppTextConstant.language,
                            contentWidget: const SizedBox.shrink(),
                            selectionItems: [
                              LanguageSelectionItem(
                                isSelected:
                                    currentLanguage.languageCode == 'en',
                                onTap: () {
                                  ref
                                      .read(languageProvider.notifier)
                                      .setLanguage('en');
                                  context.setLocale(const Locale('en'));
                                  Navigator.pop(context);
                                },
                                title: AppTextConstant.english,
                                icon: Assets.icons.usFlagIcon.svg(),
                                languageCode: 'en',
                              ),
                              Gap(20.h),
                              LanguageSelectionItem(
                                isSelected:
                                    currentLanguage.languageCode == 'ar',
                                onTap: () {
                                  ref
                                      .read(languageProvider.notifier)
                                      .setLanguage('ar');
                                  context.setLocale(const Locale('ar'));
                                  Navigator.pop(context);
                                },
                                title: AppTextConstant.arabic,
                                icon: Assets.icons.arabLaIcon.svg(),
                                languageCode: 'ar',
                              ),
                            ]);
                      },
                      title: AppTextConstant.language,
                      icon: Assets.icons.translateIcon.svg(),
                      subtitle: currentLanguage.languageCode == 'en'
                          ? AppTextConstant.english
                          : AppTextConstant.arabic,
                    ),
                    Consumer(
                      builder: (_, WidgetRef ref, __) {
                        return BottomWithSwitch(
                          icon: Assets.icons.notificationIcon.svg(),
                          title: AppTextConstant.notifications,
                          onSwitchChanged: (value) {
                            ref
                                .read(notificationPermissionProvider.notifier)
                                .togglePermission();
                          },
                          switchValue: ref
                              .watch(notificationPermissionProvider)
                              .maybeWhen(
                                data: (status) => status,
                                orElse: () => false,
                              ),
                        );
                      },
                    ),
                  ],
                ),
                ProfileSectionWidget(
                  sectionTitle: AppTextConstant.supportLegal,
                  items: [
                    BottomWithArrow(
                      onTap: () {
                        context.push(AppRoutes.helpcenter);
                      },
                      icon: Assets.icons.helpSquareIcon.svg(),
                      title: AppTextConstant.helpcenter,
                    ),
                    BottomWithArrow(
                      onTap: () {
                        context.push(AppRoutes.contantsupport);
                      },
                      title: AppTextConstant.contactsupport,
                      icon: Assets.icons.customerServiceIcon.svg(),
                    ),
                    BottomWithArrow(
                      onTap: () {
                        context.push(AppRoutes.termofservice);
                      },
                      title: AppTextConstant.termsofservice,
                      icon: Assets.icons.legalDocumentIcon.svg(),
                    ),
                    /*BottomWithArrow(
                      onTap: () {},
                      title: AppTextConstant.privacypolicy,
                      icon: Assets.icons.googleDocIcon.svg(),
                    ),*/
                  ],
                ),
                Gap(30.h)
              ],
            )),
      ),
    );
  }
}
