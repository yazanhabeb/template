import 'package:app_name/core/core.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/context_extensions.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:math';

final testQrProvider = StateProvider<int>(
  (ref) => 0,
);

class QrBottomSheetWidget extends ConsumerStatefulWidget {
  const QrBottomSheetWidget({super.key, required this.event});
  final EventDatum event;

  @override
  ConsumerState<QrBottomSheetWidget> createState() =>
      _QrBottomSheetWidgetState();
}

class _QrBottomSheetWidgetState extends ConsumerState<QrBottomSheetWidget> {
  final ScreenshotController screenshotController = ScreenshotController();
  late List<Color> qrColors;

  @override
  void initState() {
    super.initState();
    qrColors = List.generate(
      4,
      (index) => Color.fromRGBO(
        Random().nextInt(256),
        Random().nextInt(256),
        Random().nextInt(256),
        1,
      ),
    );
  }

  Future<void> _shareQrCode() async {
    try {
      final uint8list = await screenshotController.capture();
      if (uint8list != null) {
        final tempDir = await getTemporaryDirectory();
        final file =
            await File('${tempDir.path}/event_qr_${widget.event.id}.png')
                .create();
        await file.writeAsBytes(uint8list);
        await Share.shareXFiles([XFile(file.path)],
            text: 'Check out this event: ${widget.event.eventName}');
      }
    } catch (e) {
      debugPrint('Error sharing QR code: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    int val = ref.watch(testQrProvider);
    var eventUrl =
        'https://thikra-ui.heliumcloud.co/guest-join-event/${widget.event.id}';
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Expanded(
                  child: Center(
                      child: Text(
                AppTextConstant.shareQRCode,
                style: AppTextStyles.s16w600.copyWith(color: AppColors.white),
              ))),
              IconButton(
                  onPressed: () => context.pop(),
                  iconSize: 16.w,
                  icon: Assets.iconsNew.close.svg(width: 16.w, height: 16.w))
            ],
          ),
        ),
        Gap(10.h),
        Divider(
          color: AppColors.white.withValues(alpha: 0.08),
        ),
        Gap(10.h),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                Center(
                  child: Screenshot(
                    controller: screenshotController,
                    child: Container(
                      color: AppColors.white,
                      padding: EdgeInsets.all(10.w),
                      child: QrImageView(
                        data: eventUrl,
                        version: QrVersions.auto,
                        size: 200.w,
                        backgroundColor: AppColors.white,
                        eyeStyle: QrEyeStyle(
                          eyeShape: QrEyeShape.square,
                          color: qrColors[val],
                        ),
                        dataModuleStyle: QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: qrColors[val],
                        ),
                      ),
                    ),
                  ),
                ),
                Gap(15.h),
                Gap(20.h),
                BorderWidget(
                  height: 52.w,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(
                          eventUrl,
                          style: AppTextStyles.s12w400
                              .copyWith(color: AppColors.white),
                          overflow: TextOverflow.ellipsis,
                        )),
                        Gap(10.w),
                        Assets.iconsNew.cory.svg(
                          width: 20.w,
                          height: 20.w,
                        ),
                      ],
                    ),
                  ),
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: eventUrl));
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Link copied to clipboard')),
                    );
                  },
                ),
                Gap(30.h),
                SizedBox(
                  height: 70.h,
                  child: SingleChildScrollView(
                    clipBehavior: Clip.none,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ...List.generate(
                          4,
                          (index) => Padding(
                            padding:
                                EdgeInsetsGeometry.symmetric(horizontal: 10.w),
                            child: BorderWidget(
                              onTap: () {
                                ref.read(testQrProvider.notifier).update(
                                      (state) => index,
                                    );
                              },
                              width: 64.w,
                              height: 64.w,
                              radios: 16.r,
                              borderColor: val == index
                                  ? AppColors.amber1
                                  : Colors.transparent,
                              child: Container(
                                padding: EdgeInsets.all(0.w),
                                color: AppColors.white,
                                child: QrImageView(
                                  data: eventUrl,
                                  version: QrVersions.auto,
                                  eyeStyle: QrEyeStyle(
                                    eyeShape: QrEyeShape.square,
                                    color: qrColors[index],
                                  ),
                                  dataModuleStyle: QrDataModuleStyle(
                                    dataModuleShape: QrDataModuleShape.square,
                                    color: qrColors[index],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Gap(30.h),
                CustomBottonWidget(
                    gradient: MyGradient.coloredGradient,
                    height: 52.h,
                    radios: 12.r,
                    minWidth: double.infinity,
                    onPressed: _shareQrCode,
                    child: Text(
                      AppTextConstant.share,
                      style: AppTextStyles.s16w700
                          .copyWith(color: AppColors.white),
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
