import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/camera_models.dart';

final cameraFiltersProvider = StateProvider<List<CameraFilter>>((ref) {
  return [
    CameraFilter(name: 'Normal', id: 'normal', icon: '◎'),
    CameraFilter(name: 'Sepia', id: 'sepia', icon: '🟫'),
    CameraFilter(name: 'B&W', id: 'bw', icon: '⬜'),
    CameraFilter(name: 'Vivid', id: 'vivid', icon: '🌈'),
    CameraFilter(name: 'Cool', id: 'cool', icon: '❄️'),
  ];
});

final selectedFilterProvider = StateProvider<CameraFilter>((ref) {
  final filters = ref.watch(cameraFiltersProvider);
  return filters.first;
});

final shotsRemainingProvider = StateProvider<int>((ref) {
  return 8;
});

final capturedPhotosProvider = StateProvider<List<String>>((ref) {
  return [];
});

final captureModeProvider = StateProvider<String>((ref) {
  return 'photo';
});
