import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import '../providers/app_providers.dart';

/// App builder that handles global overlays and listeners
class AppBuilder extends ConsumerWidget {
  final Widget? child;

  const AppBuilder({super.key, this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final mediaQueryData = MediaQuery.of(context);
    // Calculate text scale factor with constraints
    //  final scale = mediaQueryData.textScaler.clamp(
    //  minScaleFactor: 1.0,
    //   maxScaleFactor: 1.0,
    // );
           

    return Overlay(
      initialEntries: [
        OverlayEntry(
          builder: (context) => Consumer(
            builder: (_, WidgetRef ref, __) {
              _setupGlobalListeners(ref, context);
              return GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child:child  ?? const SizedBox()
                    //MediaQuery(
                    //  data: //mediaQueryData.copyWith(textScaler: scale),
                    // child:
                    /*Column(
                  children: [
                    Expanded(child:child  ?? const SizedBox()),
                    const KeyboardSpacer(),
                  ],
                ),*/
                // ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Setup global listeners for error handling and notifications
  void _setupGlobalListeners(WidgetRef ref, BuildContext context) {
    // Listen to API errors
    ref.listen(apiErrorsProvider, (previous, next) {
      next.whenData((error) {
        if (error.statusCode == 401) {
         // StorageOperationService.instance.logout();
          return;
        }

        LazyToastSingleton.instance.showCustomToast(error.message, context);
      });
    });

    // TODO: Add other global listeners here
    // ref.listen(notificationProvider, (previous, next) { ... });
  }
}

/// Widget that creates space for the keyboard
class KeyboardSpacer extends ConsumerWidget {
  const KeyboardSpacer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final keyboardHeight = ref.watch(keyboardHeightProvider);
    return SizedBox(height: keyboardHeight);
  }
}
