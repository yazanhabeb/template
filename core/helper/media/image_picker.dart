import 'dart:async';

import 'package:app_name/core/helper/media/models/uploader_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final StreamController<UploaderModel> uploadModelStream =
    StreamController<UploaderModel>.broadcast();

final uploadModelStreamProvider = StreamProvider<UploaderModel>((ref) async* {
  yield* uploadModelStream.stream;
});

final imagesListProvider = StateProvider.autoDispose<List<XFile>>((ref) {
  return [];
});
final fileUploaderProvider =
    AutoDisposeAsyncNotifierProviderFamily<_Notifier, UploaderModel, String>(
  _Notifier.new,
);

class _Notifier extends AutoDisposeFamilyAsyncNotifier<UploaderModel, String> {
  @override
  UploaderModel build(String path) {
    Future(
      () {
        upload();
      },
    );
    return UploaderModel(data: Media(path: path));
  }

  Future<void> upload() async {
    state = const AsyncLoading<UploaderModel>().copyWithPrevious(state);
    try {
      // var response = await RemoteRepositoryImpl.instance
      //.uploadFile(state.value!.data!.path!);
      //   state = AsyncValue.data(response).copyWithPrevious(state);
      uploadModelStream.add(state.value!);
      // ignore: empty_catches
    } catch (e) {
      state = AsyncValue<UploaderModel>.error(e.toString(), StackTrace.empty)
          .copyWithPrevious(state);
    }
  }
}

enum MediaSource { camera, gallery, file } // أضفنا file هنا

final imagePickerProvider =
    AutoDisposeAsyncNotifierProviderFamily<MediaNotifier, List<XFile>, String>(
  MediaNotifier.new,
);

class MediaNotifier
    extends AutoDisposeFamilyAsyncNotifier<List<XFile>, String> {
  @override
  List<XFile> build(String id) => [];

  // دالة موحدة للاختيار تدعم الصور والملفات
  Future<bool> pick(MediaSource source, {bool multi = false}) async {
    List<XFile> files = [];
    try {
      if (source == MediaSource.file) {
        // دعم كافة أنواع الملفات (PDF, Word, الخ)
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
        // استخدام ImagePicker للكاميرا والمعرض
        final picker = ImagePicker();
        if (source == MediaSource.camera) {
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
        state = AsyncData(files);
      }
      return files.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // لتصفير الحالة عند الحذف
  void reset() => state = const AsyncData([]);
}

// تعديل القائمة لتشمل "اختيار ملف"
void showImageSourceActionSheet(String id, BuildContext context,
    {target, ref, multi = false, bool supportFiles = false}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => Consumer(
      builder: (_, WidgetRef ref, __) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take a picture'),
                onTap: () {
                  Navigator.pop(context);
                  ref
                      .read(imagePickerProvider(id).notifier)
                      .pick(MediaSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from gallery'),
                onTap: () {
                  Navigator.pop(context);
                  ref
                      .read(imagePickerProvider(id).notifier)
                      .pick(MediaSource.gallery, multi: multi);
                },
              ),
              if (supportFiles)
                ListTile(
                  leading: const Icon(Icons.insert_drive_file),
                  title: const Text('Choose a file (PDF, Doc)'),
                  onTap: () {
                    Navigator.pop(context);
                    ref
                        .read(imagePickerProvider(id).notifier)
                        .pick(MediaSource.file, multi: multi);
                  },
                ),
            ],
          ),
        );
      },
    ),
  );
}
