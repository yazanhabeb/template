import 'package:app_name/core/network/errors/error_handler.dart';
import 'package:app_name/core/network/errors/errors_listener.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/providers/language_provider.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/auth/presentation/providers/auth_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';

 import 'package:app_name/core/providers/app_providers.dart';

/// =============================
/// 🔹 APP BUILDER 🔥
/// =============================
/// مسؤول عن:
/// - Global Listeners
/// - Overlay
/// - Keyboard dismiss
/// - ربط localization
class AppBuilder extends ConsumerWidget {
  final Widget? child;

  const AppBuilder({super.key, this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// 🔥 Initialize AdaptiveSize
    AdaptiveSize.init(context);

    /// 🔥 ربط listeners مرة واحدة
    _setupGlobalListeners(ref, context);

    return Overlay(
      initialEntries: [
        OverlayEntry(
          builder: (context) {
            return GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: LocaleSyncWidget(
                child: AppLifecycleListenerWidget(
                  child: child ?? const SizedBox(),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// =============================
  /// 🔹 GLOBAL LISTENERS
  /// =============================
  void _setupGlobalListeners(WidgetRef ref, BuildContext context) {
    /// 🔥 API Errors
    ref.listen(apiErrorsProvider, (previous, next) {
      next.whenData((error) async {
        if (error is UnauthenticatedFailure ||
            error.statusCode == ResponseCode.UNAUTHORISED) {
          /// 🔥 استدعاء AuthHandler
          final authHandler = ref.read(authHandlerProvider);

          await authHandler.onLogout();

          return;
        }

        /// 🔥 اعرض toast (مستقبلاً عبر service)
        // ToastService.show(error.message);
      });
    });

    /// 🔥 مثال لإضافة listeners أخرى
    // ref.listen(notificationProvider, (prev, next) {});
  }
}

/// =============================
/// 🔹 LOCALE SYNC 🔥
/// =============================
class LocaleSyncWidget extends ConsumerWidget {
  final Widget child;

  const LocaleSyncWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(languageProvider, (_, locale) {
      context.setLocale(locale);
    });

    return child;
  }
}

/// =============================
/// 🔹 APP LIFECYCLE LISTENER 🔥
/// =============================
class AppLifecycleListenerWidget extends ConsumerStatefulWidget {
  final Widget child;

  const AppLifecycleListenerWidget({super.key, required this.child});

  @override
  ConsumerState<AppLifecycleListenerWidget> createState() =>
      _AppLifecycleListenerWidgetState();
}

class _AppLifecycleListenerWidgetState
    extends ConsumerState<AppLifecycleListenerWidget>
    with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(appLifecycleProvider.notifier).state = state;
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

/// =============================
/// 🔹 KEYBOARD SPACER
/// =============================
class KeyboardSpacer extends ConsumerWidget {
  const KeyboardSpacer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final keyboardHeight = ref.watch(keyboardHeightProvider);
    return SizedBox(height: keyboardHeight);
  }
}
