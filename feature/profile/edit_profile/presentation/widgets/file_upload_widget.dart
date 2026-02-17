import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/helper/media/image_picker.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectImageContainerWidget extends ConsumerWidget {
  final Widget child;
  final String id;
  final bool supportFiles;
  final bool isMulti;
  final double? height;

  const SelectImageContainerWidget(
      {super.key,
      required this.child,
      required this.id,
      this.height,
      this.isMulti = false,
      this.supportFiles = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // نراقب حالة اختيار الملفات المحلية
    final uploadNotifier = ref.watch(fileUploadProvider(id));
    final uploadedIds = uploadNotifier.data;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Material(
          borderRadius: BorderRadius.circular(24.r),
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              showImageSourceActionSheet(id, context,
                  supportFiles: supportFiles);
            },
            child: isMulti
                ? child
                : Visibility(
                    visible: uploadedIds.isEmpty,
                    replacement: AppImage(
                        height: height,
                        path: uploadedIds.firstOrNull?.data?.id?.getFullUrl()),
                    child: child), // هذا هو زر AttachmentsButton
          ),
        ),

        // إذا كان هناك ملف مختار محلياً، نعرض قائمة المعاينة والحذف
        if (isMulti && uploadedIds.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: Column(
              children: uploadedIds.map((file) {
                return _buildUploadedFileItem(
                    context, ref, file.data?.id ?? '');
              }).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildUploadedFileItem(
      BuildContext context, WidgetRef ref, String fileId) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(10.r),
      decoration: MyBoxDecoration.b9,
      child: Row(
        children: [
          Icon(
            Icons.attach_file_outlined,
            size: 30.r,
            color: Colors.white,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              "Attachment #${fileId.getFullUrl().split('/').last}",
              style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: AppColors.red, size: 20.r),
            onPressed: () {
              // حذف الـ ID المعين من القائمة
              ref.read(fileUploadProvider(id).notifier).removeFile(fileId);
            },
          ),
        ],
      ),
    );
  }
}

class FileUploadWidget extends ConsumerWidget {
  final String id;
  final Widget child;
  final Widget? loadingWidget;

  const FileUploadWidget({
    super.key,
    required this.id,
    required this.child,
    this.loadingWidget,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // الاستماع لاختيار الملف وبدء الرفع فوراً
    ref.listen(
      imagePickerProvider(id),
      (previous, next) {
        next.whenData((value) {
          if (value.isNotEmpty) {
            Future(() {
              ref
                  .read(fileUploadProvider(id).notifier)
                  .uploadFile(value.first.path);
            });
          }
        });
      },
    );

    final uploadState = ref.watch(fileUploadProvider(id));

    // عرض اللودر فوق المكون الأساسي أثناء الرفع
    return Stack(
      children: [
        child,
        if (uploadState.isLoading)
          Positioned.fill(
            child: Container(
              color: Colors.black26, // طبقة شفافة فوق الزر
              child: loadingWidget ?? const Center(child: SpinLoaderWidget()),
            ),
          ),
      ],
    );
  }
}
