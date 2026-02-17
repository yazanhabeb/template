import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/animated/animated_text.dart';
import 'package:blurrycontainer/blurrycontainer.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:gap/gap.dart';

// ignore: must_be_immutable
class AppBarTemplate extends StatelessWidget implements PreferredSizeWidget {
  AppBarTemplate(
      {super.key,
      this.logo,
      this.arrowColor = Colors.black,
      this.withShadow = true,
      this.withBack = true,
      this.backgroundColor,
      this.bottomPadding = 16,
      this.onTapBack,
      required this.title,
      this.gradient = true,
      this.leading,
      this.actions});

  static AppBarTemplate withBackWidget(BuildContext context,
      {Function()? onTapBack}) {
    return AppBarTemplate(
      title: '', // Empty title for minimal design
      withBack: true,
      gradient: false,
      withShadow: true,
      backgroundColor: AppColors.primary,
      onTapBack: onTapBack ?? () => Navigator.pop(context),
      actions: null, // No actions for minimal design
    );
  }

  final Widget? logo;
  final Color arrowColor;
  final bool withBack;
  final bool withShadow;
  final String title;
  final Color? backgroundColor;
  final double bottomPadding;
  final Widget? leading;
  final bool gradient;
  Function()? onTapBack;
  final List<Widget>? actions;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          padding: EdgeInsetsDirectional.only(
              // top: context.mediaQuery.viewPadding.top + 12,
              start: 8.w,
              end: 16.w,
              bottom: bottomPadding),
          decoration: BoxDecoration(
            color: AppColors.bgDark,
            boxShadow: AppColors.boxShadow16,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 10.h, left: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                  onTap: onTapBack,
                  child: Container(
                    height: 40.w,
                    width: 40.w,
                    decoration: MyBoxDecoration.b3,
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 30.w,
                    ),
                  )),
              Expanded(
                flex: 2,
                child: Hero(
                    tag: title,
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.s24w700.copyWith(
                          color: gradient || backgroundColor != null
                              ? AppColors.white
                              : null,
                          fontSize: backgroundColor != null ? 32 : 20),
                    )),
              ),
              Expanded(
                  child: Visibility(
                child: actions != null
                    ? Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                        ...actions!,
                        SizedBox(
                          width: 2.w,
                        )
                      ])
                    : logo != null
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                                logo!,
                                SizedBox(
                                  width: 2.w,
                                )
                              ])
                        : const IconButton(
                            onPressed: null,
                            icon: Icon(
                              Icons.abc,
                              color: Colors.transparent,
                            )),
              ))
            ],
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}

//===================================================================================
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar(
      {super.key,
      this.title = "",
      this.actions = const [],
      this.colorTitle,
      this.colorback,
      this.leading,
      this.titleWidget,
      this.centerTitle,
      this.bottom,
      this.showBack = true});
  final String title;
  final Widget? titleWidget;
  final List<Widget> actions;
  final bool showBack;
  final Widget? leading;
  final Color? colorTitle;
  final Color? colorback;
  final PreferredSizeWidget? bottom;
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: AppColors.bgDark,
        surfaceTintColor: AppColors.bgDark,
        bottom: bottom,
        toolbarHeight: 70.w,
        titleSpacing: 0,
        leadingWidth: (showBack || leading != null) ? 50.w : 0,
        leading: leading ??
            (!showBack
                ? const SizedBox()
                : InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 25.w, vertical: 10.w),
                      child: Icon(
                        Icons.arrow_back,
                        color: colorback ?? AppColors.white,
                        size: 20.w,
                      ),
                    ),
                  )),
        actions: [Gap(10.w), ...actions, Gap(15.w)],
        iconTheme: const IconThemeData(color: AppColors.bgDark),
        centerTitle: centerTitle ?? false,
        title: titleWidget ??
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AnimatedText(title,
                  style: AppTextStyles.s24w700.copyWith(
                    color: colorTitle ?? AppColors.white,
                  )),
            ));
  }

  @override
  Size get preferredSize => bottom != null
      ? Size.fromHeight((kToolbarHeight * 1.99).w)
      : Size.fromHeight((kToolbarHeight * 1.19).w);
}

//===========================================================
class BorderWidget extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final double? radios;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool isCenter;

  final VoidCallback? onTap;
  const BorderWidget(
      {super.key,
      this.child,
      this.width,
      this.isCenter = true,
      this.height,
      this.onTap,
      this.radios,
      this.backgroundColor,
      this.borderColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Material(
        borderRadius: BorderRadius.circular(radios ?? 12.r),
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radios ?? 12.r),
          highlightColor: Colors.transparent,
          child: CustomContainerWidget(
            width: width,
            height: height,
            borderRaduis: radios ?? 12.r,
            colorBorder: borderColor ?? AppColors.white.withValues(alpha: 0.08),
            child: BlurryContainer(
              width: width,
              height: height,
              blur: 32,
              borderRadius: BorderRadius.circular(radios ?? 12.r),
              color: backgroundColor ?? AppColors.white.withValues(alpha: 0.04),
              padding: EdgeInsets.zero,
              child: isCenter ? Center(child: child) : child ?? SizedBox(),
            ),
          ),
        ),
      ),
    );
  }
}
