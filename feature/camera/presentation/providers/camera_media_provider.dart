import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import '../models/camera_models.dart';

final cameraMediaProvider = StateNotifierProvider.family
    .autoDispose<CameraMediaNotifier, CameraMediaState, String>((ref, eventId) {
  return CameraMediaNotifier(eventId, ref);
});

class CameraMediaNotifier extends StateNotifier<CameraMediaState> {
  final String eventId;
  final Ref ref;
  CameraMediaNotifier(this.eventId, this.ref)
      : super(CameraMediaState(
          eventId: eventId,
          addedMedias: [],
          itOpened: false,
          removedMedias: [],
          shotsRemaining: 2,
        ));

  void setShotsRemaining(int count) {
    state = state.copyWith(shotsRemaining: count);
  }

  void decrementShots() {
    if (state.shotsRemaining > 0) {
      state = state.copyWith(shotsRemaining: state.shotsRemaining - 1);
    }
  }

  void addMedia(AddedMedia media) {
    state = state.copyWith(
      addedMedias: [...state.addedMedias, media],
    );
    decrementShots();
  }

  Future<void> uploadAndAddMedia(String path) async {
    final uploaderId = 'uploader.event.media.$eventId';
    final uploadNotifier = ref.read(fileUploadProvider(uploaderId).notifier);

    // Add media before start upload
    final tempMedia = AddedMedia(
      mediaId: '', // Temporary empty mediaId
      type: 'photo',
      durationSeconds: 0,
      message: '',
      path: path,
    );
    addMedia(tempMedia);

    await uploadNotifier.uploadFile(path);

    final uploadState = ref.read(fileUploadProvider(uploaderId));
    if (uploadState.isSuccess && uploadState.data.isNotEmpty) {
      final lastUpload = uploadState.data.last;
      final mediaId = lastUpload.data?.id ?? '';

      // Update the media with mediaId after upload done
      state = state.copyWith(
        addedMedias: state.addedMedias.map((m) {
          if (m.path == path && m.mediaId.isEmpty) {
            return m.copyWith(mediaId: mediaId);
          }
          return m;
        }).toList(),
      );
    }
  }

  void removeMedia(String mediaId) {
    state = state.copyWith(
      removedMedias: [...state.removedMedias, mediaId],
      addedMedias:
          state.addedMedias.where((m) => m.mediaId != mediaId).toList(),
    );
  }

  void toggleOpened() {
    state = state.copyWith(itOpened: !state.itOpened);
  }
}
