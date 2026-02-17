import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/feature/auth/presentation/providers/biome_login_provider.dart';
import 'package:app_name/feature/camera/presentation/models/camera_models.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';

@immutable
class LoginOptionPage extends ConsumerWidget {
  const LoginOptionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        body: SafeArea(
          child: Column(
            children: [
              Gap(25.h),

              /// ---------------- HEADER ----------------
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Assets.icons.logoThikra.svg(height: 40.h),
                    InkWell(
                      child: InkWell(
                        onTap: () {},
                        child: Text(
                          AppTextConstant.continueasguest,
                          style: AppTextStyles.s12w600.copyWith(
                            color: AppColors.white70,
                          ),
                        ),
                      ),
                      onTap: () {
                        context.push(AppRoutes.nav);
                      },
                    ),
                  ],
                ),
              ),

              Gap(30.h),

              /// ---------------- PHONE ART ----------------
              Expanded(child: Assets.images.hostPhoneStack.image()),

              Gap(20.h),

              /// ---------------- TITLE ----------------
              Text(
                AppTextConstant.scheduleShoot,
                style: AppTextStyles.s24w700.copyWith(
                  color: AppColors.white,
                ),
              ),

              Gap(10.h),

              /// ---------------- SUBTITLE ----------------
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  AppTextConstant.planyourevevntwitheasy,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.s14w400.copyWith(
                    color: AppColors.white70,
                  ),
                ),
              ),

              Gap(30.h),

              /// ---------------- BUTTON: PHONE ----------------
              PrimaryButton(
                text: AppTextConstant.continuewithphonenumber,
                textStyle: AppTextStyles.s14w600.copyWith(
                  color: AppColors.white,
                ),
                decoration: MyBoxDecoration.b1,
                onPressed: () {
                  context.push(AppRoutes.loginWithPhone);
                },
              ),

              Gap(16.h),

              /// ---------------- BUTTON: APPLE ----------------
              Consumer(
                builder: (context, ref, child) {
                  return PrimaryButton(
                    decoration: MyBoxDecoration.b2,
                    isLoading: ref.watch(
                      biometricLoginProvider.select((value) => value.isLoading),
                    ),
                    onPressed: () {
                      FocusManager.instance.primaryFocus?.unfocus();

                      ref
                          .read(biometricLoginProvider.notifier)
                          .biometricLogin(ref, onSuccess: () {
                        context.go(AppRoutes.nav);
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Login with Biometric",
                          style: AppTextStyles.s14w600.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        Gap(8.w),
                        Icon(
                          Icons.fingerprint_rounded,
                          size: 22.h,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  );
                },
              ),

              Gap(20.h),

              /// ---------------- OTHER LOGIN OPTIONS ----------------
              Container(
                margin: EdgeInsets.only(left: 20.w, right: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppTextConstant.youcancontinuewith,
                      style: AppTextStyles.s12w400.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        AppTextConstant.google,
                        style: AppTextStyles.s12w400.copyWith(
                            color: AppColors.white,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                    Text(
                      AppTextConstant.or,
                      style: AppTextStyles.s12w400.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context.push(AppRoutes.loginWithEmail);
                      },
                      child: Text(
                        AppTextConstant.email,
                        style: AppTextStyles.s12w400.copyWith(
                            color: AppColors.white,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                  ],
                ),
              ),

              Gap(5.h),

              Container(
                margin: EdgeInsets.only(left: 20.w, right: 20.w),
                height: 0.5.h,
                color: Colors.white30,
              ),
              Gap(25.h),

              /// ---------------- FOOTER TEXT (BOLD WHITE) ----------------
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: AppTextConstant.bycontinuingyouagree,
                        style: AppTextStyles.s9w600
                            .copyWith(color: AppColors.white70),
                      ),
                      TextSpan(
                        text: AppTextConstant.termsofservice,
                        style: AppTextStyles.s9w600.copyWith(
                            color: Colors.white70,
                            decoration: TextDecoration.lineThrough),
                      ),
                      TextSpan(
                        text: AppTextConstant.privacypolicy,
                        style: AppTextStyles.s9w600.copyWith(
                            color: AppColors.white70,
                            decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
              ),

              Gap(10.h),
            ],
          ),
        ),
      ),
    );
  }
}
