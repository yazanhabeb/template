import 'package:app_name/core/models/core_models/general_response_model.dart';
// تأكد من استيراد ملف الـ Notifier المولد (الذي يحتوي على الـ .g.dart)
import 'package:app_name/core/providers/response_model.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

typedef ModelBuilder<Model> = Widget Function(GeneralAsyncNotifier notifier);

class RequestModel<Model extends GeneralResponseModel>
    extends ConsumerStatefulWidget {
  const RequestModel({
    super.key,
    required this.requestCallBack,
    required this.builder,
    this.onSuccess,
    this.child,
    this.showShimmer = true,
  });

  final Widget? child;
  final RepositoryCallBack requestCallBack;
  final ModelBuilder<Model> builder;
  final void Function(Model model)? onSuccess;
  final bool showShimmer;

  @override
  ConsumerState<RequestModel<Model>> createState() =>
      _RequestModelState<Model>();
}

class _RequestModelState<Model extends GeneralResponseModel>
    extends ConsumerState<RequestModel<Model>> {
  @override
  Widget build(BuildContext context) {
    // 1. الوصول للـ Notifier والـ State عبر الـ Provider المولد
    // نستخدم الـ Provider الذي تم إنتاجه بواسطة @riverpod
    final provider = generalAsyncProvider(widget.requestCallBack);

    final asyncState = ref.watch(provider);
    final notifier = ref.read(provider.notifier);

    // 2. المستمع (Listener) البديل لـ BlocListener
    ref.listen(provider, (previous, next) {
      next.whenOrNull(
        error: (error, stack) {
          
          // يمكنك استخدام ScaffoldMessenger أو Toast هنا
          debugPrint("Error in RequestModel: $error");
        },
        data: (data) {
          if (widget.onSuccess != null && data is Model) {
            HapticFeedback.mediumImpact();
            widget.onSuccess!(data);
          }
        },
      );
    });

    // 3. منطق الـ UI مع الـ Shimmer
    // في Riverpod 3، نستخدم isLoading للتحقق من الحالة
    if (widget.showShimmer && asyncState.isLoading && widget.child == null) {
      return Shimmer.fromColors(
        period: const Duration(seconds: 1),
        baseColor: AppColors.blueDarkPurple,
        highlightColor: AppColors.amber2,
        child: widget.builder(notifier),
      );
    }

    // إذا كان هناك child مخصص للتحميل (مثل Shimmer جاهز من الخارج)
    if (asyncState.isLoading && widget.child != null) {
      return widget.child!;
    }

    return widget.builder(notifier);
  }
}
