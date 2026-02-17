import 'dart:io';

import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:app_name/feature/camera/presentation/providers/camera_media_provider.dart';
import 'package:app_name/feature/events/a_dialogs/finihed_shots_dialog.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/event_details/presention/providers/update_event_media_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/camera/presentation/models/camera_models.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:blurrycontainer/blurrycontainer.dart';
import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class AppCameraPage extends ConsumerStatefulWidget {
  const AppCameraPage({super.key, required this.event});
  final EventCamera event;

  @override
  ConsumerState<AppCameraPage> createState() => _AppCameraPageState();
}

class _AppCameraPageState extends ConsumerState<AppCameraPage> {
  final int guestsJoined = 64;
  String? _lastPhotoPath;
  String? _lastVideoPath;

  // متحكم السكرول للفلاتر
  final PageController _filterController =
      PageController(viewportFraction: 0.22);
  int _currentFilterIndex = 0;

  final List<AwesomeFilter> filters = [
    AwesomeFilter.None,
    AwesomeFilter.AddictiveRed,
    AwesomeFilter.Clarendon,
    AwesomeFilter.Ginza,
    AwesomeFilter.Crema,
    AwesomeFilter.Brooklyn,
    AwesomeFilter.Gingham,
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(cameraMediaProvider(widget.event.eventId).notifier)
          .setShotsRemaining(widget.event.shotsRemaining);
    });
  }

  @override
  void dispose() {
    _filterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uploaderId = 'uploader.event.media.${widget.event.eventId}';

    ref.listen<DataStateModel<dynamic>>(updateEventMediaProvider,
        (previous, next) {
      if (next.isSuccess) {
        // ignore: unused_result
        ref.refresh(mediaSectionProvider(widget.event.eventId).future);
        Navigator.pop(context);
      }
    });

    ref.listen(
      fileUploadProvider(uploaderId),
      (previous, next) {},
    );
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          CameraAwesomeBuilder.custom(
            saveConfig: SaveConfig.photoAndVideo(
              photoPathBuilder: (sensors) async {
                final dir = await getTemporaryDirectory();
                _lastPhotoPath = p.join(dir.path,
                    'photo_${DateTime.now().millisecondsSinceEpoch}.jpg');
                return SingleCaptureRequest(
                  _lastPhotoPath!,
                  sensors.first,
                );
              },
              videoPathBuilder: (sensors) async {
                final dir = await getTemporaryDirectory();
                _lastVideoPath = p.join(dir.path,
                    'video_${DateTime.now().millisecondsSinceEpoch}.mp4');
                return SingleCaptureRequest(
                  _lastVideoPath!,
                  sensors.first,
                );
              },
            ),
            sensorConfig: SensorConfig.single(
              sensor: Sensor.type(SensorType
                  .wideAngle), // تم التغيير لـ wideAngle لضمان التوافق
              aspectRatio: CameraAspectRatios.ratio_16_9,
            ),
            builder: (state, preview) {
              return state.when(
                onPhotoMode: (s) => _ui(context, s, preview, state),
                onVideoMode: (s) => _ui(context, s, preview, state),
                onVideoRecordingMode: (s) => _ui(context, s, preview, state),
                onPreparingCamera: (_) => const Center(
                    child: CircularProgressIndicator(color: Colors.yellow)),
              );
            },
          ),
          Consumer(
            builder: (_, WidgetRef ref, __) {
              return Visibility(
                visible:
                    ref.watch(cameraMediaProvider(widget.event.eventId).select(
                  (value) => value.shotsRemaining <= 0,
                )),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FinihedShotsDialog(
                      widget.event.eventId,
                      allowMessages:   widget.event.allowMessages,
                      onFinish: submit,
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }

  // myShowModelBottomSheet(context, child: FinihedShotsDialog());
  void submit() async {
    final mediaState = ref.read(cameraMediaProvider(widget.event.eventId));
    if (mediaState.addedMedias.isEmpty) {
      return;
    }
    if (mediaState.addedMedias
        .where((element) => element.mediaId.isEmpty)
        .isNotEmpty) {
      return;
    }
    await ref.read(updateEventMediaProvider.notifier).submit(
          eventId: widget.event.eventId,
          addedMedias: mediaState.addedMedias
              .map((e) => {
                    "mediaId": e.mediaId,
                    "type": e.type,
                    "durationSeconds": e.durationSeconds,
                    "message": e.message,
                  })
              .toList(),
          removedMedias: mediaState.removedMedias,
        );
  }

  Widget _ui(BuildContext context, CameraState state, AnalysisPreview preview,
      dynamic builderState) {
    final mediaState = ref.watch(cameraMediaProvider(widget.event.eventId));
    final shotsRemaining = mediaState.shotsRemaining;
    final isPhoto = state is PhotoCameraState;
    final isRecording = state is VideoRecordingCameraState;

    return Stack(
      children: [
        /// ───────────── TOP BAR ─────────────
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: BlurryContainer(
            padding:
                EdgeInsetsGeometry.only(top: 50.h, left: 16.w, right: 16.w),
            height: 130.h,
            borderRadius: BorderRadius.zero,
            color: AppColors.black.withValues(alpha: 0.5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleIcon(
                    iconWidget: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.iconsNew.camClose
                          .svg(width: 24.w, height: 24.w),
                    ),
                    Icons.close,
                    () => Navigator.pop(context)),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(widget.event.eventName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    Text("$guestsJoined Guests joined",
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 11)),
                  ],
                ),
                Consumer(
                  builder: (_, WidgetRef ref, __) {
                    final uploaderId =
                        'uploader.event.media.${widget.event.eventId}';
                    final isLoading =
                        ref.watch(fileUploadProvider(uploaderId).select(
                      (value) => value.isLoading,
                    ));
                    final isUpLoading =
                        ref.watch(updateEventMediaProvider.select(
                      (value) => value.isLoading,
                    ));

                    return isLoading || isUpLoading
                        ? SpinLoaderWidget()
                        : _circleIcon(
                            iconWidget: Padding(
                              padding: const EdgeInsets.all(3),
                              child: Assets.iconsNew.cam
                                  .svg(width: 24.w, height: 24.w),
                            ),
                            Icons.cloud_upload_outlined,
                            submit);
                  },
                ),
              ],
            ),
          ),
        ),

        /// ───────────── FILTER BAR (Live Preview) ─────────────
        Positioned(
          bottom: 150,
          left: 0,
          right: 0,
          child: SizedBox(
            height: 110,
            child: PageView.builder(
              controller: _filterController,
              itemCount: filters.length,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (index) {
                setState(() => _currentFilterIndex = index);
                state.setFilter(filters[index]);
              },
              itemBuilder: (context, index) {
                final isSelected = _currentFilterIndex == index;
                return AnimatedScale(
                  scale: isSelected ? 1.0 : 0.75,
                  duration: const Duration(milliseconds: 250),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () => _filterController.animateToPage(index,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut),
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color:
                                    isSelected ? Colors.yellow : Colors.white24,
                                width: 2.5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: AwesomeFilterWidget(
                              state: state,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        filters[index].name.toUpperCase(),
                        style: TextStyle(
                            color: isSelected ? Colors.yellow : Colors.white54,
                            fontSize: 9,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        /// ───────────── BOTTOM CONTROLS ─────────────
        Positioned(
          bottom: 30,
          left: 24,
          right: 24,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _modeText("VIDEO", !isPhoto,
                      () => state.setState(CaptureMode.video)),
                  const SizedBox(width: 40),
                  _modeText("PHOTO", isPhoto,
                      () => state.setState(CaptureMode.photo)),
                ],
              ),
              const SizedBox(height: 20),
              Stack(
                children: [
                  Row(
                    children: [
                      _shotsCounter(shotsRemaining),
                      Spacer(),
                      _buildImageStack(mediaState)
                    ],
                  ),
                  Center(
                      child:
                          _captureButton(state, isRecording, shotsRemaining)),
                  // _galleryPreview(),  Spacer(),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Helper Widgets ---

  Widget _captureButton(
      CameraState state, bool isRecording, int shotsRemaining) {
    return GestureDetector(
      onTap: () async {
        if (state is PhotoCameraState) {
          if (shotsRemaining == 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("No shots remaining!")),
            );
            return;
          }
          await state.takePhoto();
          if (_lastPhotoPath != null) {
            ref
                .read(cameraMediaProvider(widget.event.eventId).notifier)
                .uploadAndAddMedia(_lastPhotoPath!);
          }
        } else if (state is VideoCameraState) {
          if (shotsRemaining == 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("No shots remaining!")),
            );
            return;
          }
          await state.startRecording();
        } else if (state is VideoRecordingCameraState) {
          await state.stopRecording();
        }
      },
      child: Container(
        width: 85,
        height: 85,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: Container(
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isRecording ? Colors.red : Colors.white,
            borderRadius: BorderRadius.circular(isRecording ? 8 : 40),
          ),
        ),
      ),
    );
  }

  Widget _shotsCounter(int shotsRemaining) {
    return Row(
      children: [
        Text((shotsRemaining).toString(),
            // "$shotsRemaining",
            style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
        Gap(5.w),
        Text("SHOTS\nREMAINING",
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 10.sp)),
      ],
    );
    return SizedBox(
      height: 73.h,
      child: Row(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                ...List.generate(
                  shotsRemaining + 1,
                  (index) => Text((index).toString(),
                      // "$shotsRemaining",
                      style: (index == shotsRemaining)
                          ? const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700)
                          : TextStyle(
                              color: Colors.white.withValues(alpha: 0.3),
                              fontSize: 20,
                              fontWeight: FontWeight.w700)),
                )
              ],
            ),
          ),
          Gap(5.w),
          Text("SHOTS\nREMAINING",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 10.sp)),
        ],
      ),
    );
  }

  Widget _galleryPreview() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white24),
        image: const DecorationImage(
          image: NetworkImage("https://picsum.photos/100"), // تجريبي
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _circleIcon(IconData icon, VoidCallback onTap, {Widget? iconWidget}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.w,
        width: 44.w,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: Colors.black45, borderRadius: BorderRadius.circular(12.r)),
        child: iconWidget ?? Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _modeText(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(text,
              style: TextStyle(
                  color: active ? Colors.yellow : Colors.white54,
                  fontSize: 14,
                  fontWeight: FontWeight.bold)),
          if (active)
            Container(
                margin: const EdgeInsets.only(top: 4),
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                    color: Colors.yellow, shape: BoxShape.circle)),
        ],
      ),
    );
  }

  Widget _buildImageStack(CameraMediaState mediaState) {
    final medias = mediaState.addedMedias;
    final itOpened = mediaState.itOpened;

    return GestureDetector(
      onTap: () {
        ref
            .read(cameraMediaProvider(widget.event.eventId).notifier)
            .toggleOpened();
      },
      child: Opacity(
        opacity: itOpened ? 1.0 : 0.7,
        child: SizedBox(
          width: 100.w,
          height: 74.h,
          child: Stack(
            children: [
              if (medias.length >= 3)
                _rotatedThumbnail(-0.3, medias[medias.length - 3].path, 20,
                    isFile: true),
              if (medias.length >= 2)
                _rotatedThumbnail(0, medias[medias.length - 2].path, 5,
                    isFile: true),
              if (medias.isNotEmpty)
                _rotatedThumbnail(0.5, medias.last.path, 0, isFile: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rotatedThumbnail(double angle, String path, double rightPadding,
      {bool isFile = false}) {
    return Positioned(
      right: rightPadding,
      child: Transform.rotate(
        angle: angle,
        child: Container(
          width: 40.w,
          height: 55.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            border: Border.all(color: Colors.white, width: 0.8),
            image: DecorationImage(
              image: isFile
                  ? FileImage(File(path))
                  : AssetImage(path) as ImageProvider,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
