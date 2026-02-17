import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/material.dart';
import 'package:app_settings/app_settings.dart';
import 'app_providers.dart';

part 'notification_permission_provider.g.dart';

@riverpod
class NotificationPermission extends _$NotificationPermission {
  @override
  FutureOr<bool> build() async {
    // Listen to app lifecycle changes to refresh status
    ref.listen(appLifecycleProvider, (previous, next) {
      if (next == AppLifecycleState.resumed) {
        updateStatus();
      }
    });

    final status = await Permission.notification.status;
    return status.isGranted;
  }

  Future<void> updateStatus() async {
    final status = await Permission.notification.status;
    state = AsyncValue.data(status.isGranted);
  }

  Future<void> togglePermission() async {
    final status = await Permission.notification.status;

    if (status.isGranted) {
      // If already granted, we can't un-grant it programmatically.
      // We should open settings to let user disable it.
      await AppSettings.openAppSettings(type: AppSettingsType.notification);
    } else {
      // If not granted, request it.
      final result = await Permission.notification.request();
      if (result.isPermanentlyDenied || result.isDenied) {
        // Some Android versions might need to go to settings even if just denied once if they checked "don't ask again"
        //  if (result.isPermanentlyDenied) {
        await AppSettings.openAppSettings(type: AppSettingsType.notification);
        // }
      }
      state = AsyncValue.data(result.isGranted);
    }
  }
}
