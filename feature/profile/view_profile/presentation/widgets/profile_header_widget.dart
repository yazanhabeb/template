import 'package:app_name/core/core.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/profile_action_button.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class ProfileHeader extends StatelessWidget {
  // المتغيرات الرئيسية (جميعها اختيارية لاستخدامها في حالات مختلفة)
  final String? userName;
  final String? userPhone;
  final Widget?
      profileImageWidget; // يسمح بتمرير صورة من الشبكة أو أي ويدجت آخر
  final String? editButtonText;
  final VoidCallback? onEditPressed;
  final Widget? rightMostIcon; // الأيقونة اليمينية في التصميم (Logout Icon)
  final String? url;

  const ProfileHeader({
    super.key,
    this.userName,
    this.url,
    this.userPhone,
    this.profileImageWidget,
    this.editButtonText,
    this.onEditPressed,
    this.rightMostIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.bgDark,
          //borderRadius: BorderRadius.circular(12.r),
        ),
        //padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- 1. الصورة الشخصية
            profileImageWidget ?? _buildDefaultProfileImage(),

            Gap(12.w),

            // --- 2. الاسم ورقم الهاتف  ---
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // NAME
                  if (userName != null)
                    Text(
                      userName!,
                      style: AppTextStyles.s14w600
                          .copyWith(color: AppColors.white),
                    ),
                  //  PHONE NUMBER
                  if (userPhone != null)
                    Text(
                      userPhone!,
                      style: AppTextStyles.s12w400
                          .copyWith(color: AppColors.white),
                    ),
                ],
              ),
            ),

            // --- 3. زر "Edit Profile"   ---
            if (editButtonText != null)
              ProfileActionButton(
                onTap: () {
                  context.push(AppRoutes.editprofile);
                },
                icon: Assets.icons.pencilEditIcon.svg(width: 20.w),
                text: AppTextConstant.editprofile,
              )
          ],
        ),
      ),
    );
  }

///////////////// personal photo///////////
  Widget _buildDefaultProfileImage() {
  
    return SizedBox(
      width: 88.w, // image width + right position of icon
      height: 105.w, // image height + bottom position
      child: Stack(
        children: [
          Positioned(
            bottom: 15.h,
            child: Container(
              decoration: BoxDecoration(
                //shape: BoxShape.circle,
                color: AppColors.bgDark,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: AppImage(
                path: url?.getFullUrl() ?? '',
                width: 88.w,
                borderRadius: BorderRadius.circular(10.r),
                height: 88.w,
                fit: BoxFit.cover,
              ),
            ),
          ),
          ////ICONE
          Positioned(
            bottom: 0.h,
            right: 20.w,
            child: Container(
              width: 44.w,
              height: 44.w,
              padding: EdgeInsets.all(4.w),
              decoration: MyBoxDecoration.b1.copyWith(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r)),
              child: Assets.icons.cameraAiIcon.svg(width: 20.w),
            ),
          ),
        ],
      ),
    );
  }
}
