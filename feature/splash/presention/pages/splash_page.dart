import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fullscreen_window/fullscreen_window.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  createState() => _StartAppPage();
}

class _StartAppPage extends ConsumerState<SplashPage> {
  @override
  void initState() {
    FullScreenWindow.setFullScreen(true);

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        FullScreenWindow.setFullScreen(false);

        if (StorageOperationService.instance.isAuth()) {
          context.go(AppRoutes.nav);
        } else {
          context.go(AppRoutes.login);
        }
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.bgDark,
      body: SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Image.asset(
                Assets.images.hostSplash.path,
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: SvgPicture.asset(
                Assets.icons.logoThikra.path,
                width: 190.w,
                height: 75.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
