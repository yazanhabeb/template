import 'dart:async';
import 'package:app_name/core/helper/media/models/uploader_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

// سيتم توليد هذا الملف بواسطة build_runner
part 'media_uploader.g.dart';

// --- Streams & Controllers ---

final StreamController<UploaderModel> uploadModelStream =
    StreamController<UploaderModel>.broadcast();

@riverpod
Stream<UploaderModel> uploadModelStreamProvider(Ref ref) async* {
  yield* uploadModelStream.stream;
}

// --- State Providers ---

@riverpod
class ImagesList extends _$ImagesList {
  @override
  List<XFile> build() => [];

  void addAll(List<XFile> files) => state = [...state, ...files];
  void clear() => state = [];
}

// --- File Uploader Notifier ---

@riverpod
class FileUploader extends _$FileUploader {
  @override
  FutureOr<UploaderModel> build(String path) {
    // ميزة Riverpod 3 الجديدة: تنفيذ وظيفة بعد بناء الـ Provider مباشرة
   /* ref.li(pathProvider, ((previous, next) {
      if (next.hasValue && previous == null) {
        upload();
      }
    });*/

    return UploaderModel(data: Media(path: path));
  }

  Future<void> upload() async {
    // استخدام copyWithPrevious للحفاظ على البيانات القديمة أثناء التحميل
    state = const AsyncLoading<UploaderModel>().copyWithPrevious(state);

    try {
      // هنا تضع كود الـ API الخاص بك
      // var response = await ref.read(remoteRepositoryProvider).uploadFile(path);

      // كود تجريبي
      await Future.delayed(const Duration(seconds: 1));

      if (state.hasValue) {
        uploadModelStream.add(state.value!);
      }
    } catch (e, stack) {
      state = AsyncError<UploaderModel>(e, stack).copyWithPrevious(state);
    }
  }
}

// --- Media Picker Notifier ---

enum MediaSourceType { camera, gallery, file }

@riverpod
class MediaPicker extends _$MediaPicker {
  @override
  List<XFile> build(String id) => [];

  Future<bool> pick(MediaSourceType source, {bool multi = false}) async {
    List<XFile> files = [];
    try {
      if (source == MediaSourceType.file) {
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          allowMultiple: multi,
          type: FileType.custom,
          allowedExtensions: ['jpg', 'png', 'pdf', 'doc', 'docx'],
        );
        if (result != null) {
          files.addAll(result.files
              .where((f) => f.path != null)
              .map((f) => XFile(f.path!)));
        }
      } else {
        final picker = ImagePicker();
        if (source == MediaSourceType.camera) {
          final res = await picker.pickImage(source: ImageSource.camera);
          if (res != null) files.add(res);
        } else {
          if (multi) {
            files.addAll(await picker.pickMultiImage());
          } else {
            final res = await picker.pickImage(source: ImageSource.gallery);
            if (res != null) files.add(res);
          }
        }
      }

      if (files.isNotEmpty) {
        state = files;
      }
      return files.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  void reset() => state = [];
}

// --- UI Actions ---

void showImageSourceActionSheet(String id, BuildContext context,
    {bool multi = false, bool supportFiles = false}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (ctx) => Consumer(
      builder: (context, ref, _) {
        final picker = ref.read(mediaPickerProvider(id).notifier);

        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take a picture'),
                onTap: () async {
                  Navigator.pop(context);
                  await picker.pick(MediaSourceType.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  await picker.pick(MediaSourceType.gallery, multi: multi);
                },
              ),
              if (supportFiles)
                ListTile(
                  leading: const Icon(Icons.insert_drive_file),
                  title: const Text('Choose a file (PDF, Doc)'),
                  onTap: () async {
                    Navigator.pop(context);
                    await picker.pick(MediaSourceType.file, multi: multi);
                  },
                ),
            ],
          ),
        );
      },
    ),
  );
}
