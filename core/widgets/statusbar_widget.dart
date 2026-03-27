import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StatusbarWidget extends StatelessWidget {
  final Widget child;
  final bool top;
  const StatusbarWidget({super.key, required this.child, this.top = true});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
          statusBarColor: AppColors.bgDark),
      child: SafeArea(
        top: top,
        child: child,
      ),
    );
  }
}

class SystemUiWrapper extends StatelessWidget {
  final Widget child;
  final Color statusBarColor;
  final Color navBarColor;
  final bool immersive;

  const SystemUiWrapper({
    super.key,
    required this.child,
    this.statusBarColor = Colors.black,
    this.navBarColor = Colors.black,
    this.immersive = false,
  });

  @override
  Widget build(BuildContext context) {
    SystemUiManager.setStyle(
      statusBarColor: statusBarColor,
      navBarColor: navBarColor,
      immersive: immersive,
    );

    return child;
  }
}

class SystemUiManager {
  static void setStyle({
    required Color statusBarColor,
    required Color navBarColor,
    bool immersive = false,
  }) {
    final isDark =
        ThemeData.estimateBrightnessForColor(statusBarColor) == Brightness.dark;

    final style = SystemUiOverlayStyle(
      // ✅ Status Bar
      statusBarColor: statusBarColor,
      statusBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark, // Android
      statusBarBrightness:
          isDark ? Brightness.dark : Brightness.light, // iOS (عكسي)

      // ✅ Navigation Bar (Android)
      systemNavigationBarColor: navBarColor,
      systemNavigationBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark,
    );

    SystemChrome.setSystemUIOverlayStyle(style);

    // ✅ Immersive Mode
    if (immersive) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
          overlays: SystemUiOverlay.values);
    }
  }
}
