// ignore_for_file: recursive_getters

import 'dart:math';
import 'dart:ui';
import 'package:flutter/widgets.dart';

/// نظام تحجيم UI كامل ذكي
/// - خط
/// - مسافات
/// - Radius
/// بدون context وبدون أي مكتبات خارجية

class SmartUIScale {
  SmartUIScale._();

  /// عرض التصميم في Figma
  static const double designWidth = 393;

  /// حدود آمنة للسكيل
  static const double minScale = 0.85;
  static const double maxScale = 1.4;

  // Breakpoints
  static const double tabletBreakpoint = 600;
  static const double largeTabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  static double get _devicePixelRatio =>
      WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

  static Size get _physicalSize =>
      WidgetsBinding.instance.platformDispatcher.views.first.physicalSize;

  /// العرض الحقيقي
  static double get screenWidth => _physicalSize.width / _devicePixelRatio;

  /// الارتفاع الحقيقي
  static double get screenHeight => _physicalSize.height / _devicePixelRatio;

  /// أقصر جانب (مفيد لتمييز الهاتف الرأسي عن التابلت)
  static double get shortestSide =>
      screenWidth < screenHeight ? screenWidth : screenHeight;

  /// يحدد نوع الجهاز
  static DeviceType get deviceType {
    if (screenWidth >= desktopBreakpoint) return DeviceType.desktop;
    if (screenWidth >= largeTabletBreakpoint) return DeviceType.largeTablet;
    if (screenWidth >= tabletBreakpoint || shortestSide >= tabletBreakpoint)
      return DeviceType.tablet;
    return DeviceType.mobile;
  }

  /// عامل قاعدة (خط أساسي)
  /// يستخدم مع تصحيح وفق الفئة (mobile/tablet/desktop)
  static double get baseFactor {
    final raw = screenWidth / designWidth;
    // نحدّده أولاً بين min/max
    final clamped = raw.clamp(minScale, maxScale);

    // تحسينات خاصة بالتابلت: نخفف الزيادة
    switch (deviceType) {
      case DeviceType.mobile:
        return clamped; // يعتمد مباشرة
      case DeviceType.tablet:
        // عندما يكون width أكبر من التصميم لكن أقل من largeTablet نستخدم زيادة معتدلة
        return 1.0 + (clamped - 1.0) * 0.6; // تخفيف التضخيم إلى 60%
      case DeviceType.largeTablet:
        return 1.0 + (clamped - 1.0) * 0.45; // أقل تضخيم للتابلت الكبير
      case DeviceType.desktop:
        return 1.0 + (clamped - 1.0) * 0.35; // حتى أقل للـ desktop
    }
  }

  /// منفصل لمعامل الخط (نحن نريد أن يكون النص أقل تضخيمًا عمومًا)
  static double fontFactor() {
    final f = baseFactor;
    // تقليل تأثير التضخيم للنصوص على التابلت/ديسكتوب
    if (deviceType == DeviceType.tablet) return 1.0 + (f - 1.0) * 0.8;
    if (deviceType == DeviceType.largeTablet) return 1.0 + (f - 1.0) * 0.6;
    if (deviceType == DeviceType.desktop) return 1.0 + (f - 1.0) * 0.5;
    return f;
  }

  /// منفصل لمسافات/padding (نرغب ببعض التضخيم حتى تبدو المساحة مناسبة)
  static double spaceFactor() {
    final f = baseFactor;
    if (deviceType == DeviceType.tablet) return 1.0 + (f - 1.0) * 1.0;
    if (deviceType == DeviceType.largeTablet) return 1.0 + (f - 1.0) * 1.05;
    if (deviceType == DeviceType.desktop) return 1.0 + (f - 1.0) * 1.1;
    return f;
  }

  /// منفصل للـ radius
  static double radiusFactor() {
    final f = baseFactor;
    // عادة نرغب بزاوية أكبر قليلاً على التابلت
    if (deviceType == DeviceType.tablet) return 1.0 + (f - 1.0) * 0.9;
    if (deviceType == DeviceType.largeTablet) return 1.0 + (f - 1.0) * 0.8;
    if (deviceType == DeviceType.desktop) return 1.0 + (f - 1.0) * 0.7;
    return f;
  }

  // تطبيقات فعلية
  static double font(double size) => size * fontFactor();
  static double space(double size) => size * spaceFactor();
  static double radius(double size) => size * radiusFactor();
}

enum DeviceType { mobile, tablet, largeTablet, desktop }

/// =========================
/// Extensions
/// =========================

extension SmartFontExt on num {
  double get sp =>
      AdaptiveSize.sp(this.toDouble()); //SmartUIScale.font(toDouble());
}

extension SmartSpaceExt on num {
  double get w =>
      AdaptiveSize.w(this.toDouble()); //SmartUIScale.space(toDouble());
  double get h =>
      AdaptiveSize.h(this.toDouble()); //SmartUIScale.space(toDouble());
}

extension SmartRadiusExt on num {
  double get r =>
      AdaptiveSize.r(this.toDouble()); //SmartUIScale.radius(toDouble());
}

class AdaptiveSize {
  static const double designWidth = 393;
  static const double designHeight = 812;

  static late double _scale;
  static late double _width;
  static late double _height;

  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    _width = mediaQuery.size.width;
    _height = mediaQuery.size.height;

    final scaleW = _width / designWidth;
    final scaleH = _height / designHeight;

    // موازنة بين العرض والطول
    _scale = (scaleW + scaleH) / 2;

    // حماية من التضخم
    _scale = _scale.clamp(0.9, 1.8);

    // نميز بين هاتف و تابلت
    final bool isTablet = _width >= 600;
 
    if (isTablet) {
      // للتابلت نستخدم logarithmic scaling (أكثر ثبات بصرياً)
      final factor = log(_width / designWidth + 1) + 1;
      _scale = factor.clamp(1.7, 1.95);
    } else {
      // للموبايل scaling طبيعي
      final factor = _width / designWidth;
      _scale = factor.clamp(0.9, 1.15);
    }
  }

  /// حجم الخط
  static double sp(double size) => size * _scale;

  /// عرض
  static double w(double size) => size * (_width / designWidth);

  /// ارتفاع
  static double h(double size) => size * (_height / designHeight);

  /// المسافات
  static double space(double size) => size * _scale;

  /// الزوايا
  static double r(double size) => size * _scale;
}
