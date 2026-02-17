
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app_name/feature/camera/index.dart';
import 'package:app_name/route/app_router.dart';

class CameraUsageExample extends StatelessWidget {
  const CameraUsageExample({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        final event = EventCamera(
          eventId: '550e8400-e29b-41d4-a716-446655440000',
          eventName: "Kinanalqari's Birthday Party",
          guestCount: 64,
          shotsRemaining: 8,
        );
        
        context.push(AppRoutes.camera, extra: event);
      },
      child: const Text('Open Camera'),
    );
  }
}
