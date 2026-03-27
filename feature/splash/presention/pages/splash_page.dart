import 'package:app_name/core/navigation/route_mapper.dart';
import 'package:app_name/feature/splash/presention/providers/splash_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashProvider, (prev, next) {
      next.whenOrNull(
        data: (destination) {
          final route = RouteMapper.mapSplash(destination);
          context.go(route);
        },
      );
    });

    return Scaffold(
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
