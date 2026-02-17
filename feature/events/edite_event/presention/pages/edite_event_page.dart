import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/event_details/presention/providers/events_dtail_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:app_name/core/helper/media/image_picker.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/feature/events/create_event/presention/widgets/item_ctreate_event_widget.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/widgets/file_upload_widget.dart'
    hide Gap;
import 'package:app_name/route/app_router.dart';
import 'package:gap/gap.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

// Imports الخاصة بمشروعك (تأكد من مطابقتها لمساراتك)
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/create_event/data/models/price_package_model.dart';
import 'package:app_name/feature/events/create_event/data/models/create_event_param_model.dart';
import 'package:app_name/feature/events/edite_event/presention/providers/update_event_provider.dart';
import 'package:app_name/feature/events/create_event/presention/providers/price_packages_provider.dart';
import 'package:app_name/feature/events/create_event/presention/providers/create_event_form_provider.dart';
import 'package:app_name/feature/nav/presentation/pages/nav_page.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:go_router/go_router.dart';

class EditeEventPage extends ConsumerStatefulWidget {
  const EditeEventPage(this.event, {super.key});
  final EventDatum event;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EditeEventPageState();
}

class _EditeEventPageState extends ConsumerState<EditeEventPage> {
  final formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();
  bool _isInitialized = false;

  // Keys for scrolling to errors
  final GlobalKey _dateTimeKey = GlobalKey();
  final GlobalKey _packageKey = GlobalKey();
  final GlobalKey _autoDeleteKey = GlobalKey();
  final GlobalKey _printedPhotosKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Reset file upload states
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(fileUploadProvider(Strings.uploadereventbackground));
      ref.invalidate(fileUploadProvider(Strings.uploadereventlogo));
    });
  }

  Future<void> _initializeForm(EventDatum event) async {
    ref.read(startDateTimeProvider.notifier).state = event.startDateTime;
    ref.read(endDateTimeProvider.notifier).state = event.endDateTime;
    ref.read(allowGalleryUploadProvider.notifier).state =
        event.allowGalleryUpload ?? false;
    ref.read(allowViewOthersMediaProvider.notifier).state =
        event.allowViewOthersMedia ?? false;
    ref.read(allowShortMessageProvider.notifier).state =
        event.allowShortMessage ?? false;
    ref.read(allowShortVideoProvider.notifier).state =
        event.allowShortVideo ?? false;
    ref.read(requireHostApprovalProvider.notifier).state =
        event.requireHostApproval ?? false;
    ref.read(makeEventPublicAfterExpiryProvider.notifier).state =
        event.makeEventPublicAfterExpiry ?? false;
    ref.read(allowPrintedAlbumProvider.notifier).state =
        event.allowPrintedAlbum ?? false;
    ref.read(allowGiftsProvider.notifier).state = event.allowGifts ?? false;
    // Initialize text fields managed by tEDCProvider
    ref.read(tEDCProvider(Strings.autoDeleteAfterHoursInput)).text =
        (event.autoDeleteAfterHours ?? 48).toString();
    ref.read(tEDCProvider(Strings.numberOfPrintedPhotosInput)).text =
        (event.numberOfPrintedPhotos ?? 0).toString();
    ref.read(tEDCProvider(Strings.eventNameInput)).text = event.eventName ?? '';
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // دالة لإخفاء الكيبورد برمجياً
  void _unfocus() => FocusManager.instance.primaryFocus?.unfocus();

  // دالة للسكرول للحقل الذي به خطأ
  void _scrollToError(GlobalKey key) {
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        alignment: 0.1,
      );
    }
  }

  bool _isInvalid(String key, List<String? Function(String?)> validators) {
    return FormBuilderValidators.compose(validators)(getInput(ref, key)) !=
        null;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      tEDCProvider(Strings.autoDeleteAfterHoursInput),
      (previous, next) {},
    );
    ref.listen(
      tEDCProvider(Strings.numberOfPrintedPhotosInput),
      (previous, next) {},
    );
    ref.listen(
      tEDCProvider(Strings.eventNameInput),
      (previous, next) {},
    );
    // الاستماع لنجاح عملية إنشاء الحدث
    ref.listen<DataStateModel<EventDatum>>(updateEventProvider,
        (previous, next) {
      if (next.isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppTextConstant.eventSucces),
            backgroundColor: Colors.green,
          ),
        );
        ref.read(pageIndexProvider.notifier).state = 1;
        Navigator.pop(context);
      }
    });

    final eventAsync = ref.watch(eventFetchProvider(widget.event.id ?? ""));

    ref.listen<AsyncValue<EventDatum>>(
      eventFetchProvider(widget.event.id ?? ""),
      (previous, next) {
        if (!_isInitialized && next is AsyncData<EventDatum>) {
          _isInitialized = true;
          Future.delayed(Duration.zero, () {
            if (mounted) {
              _initializeForm(next.value);
            }
          });
        }
      },
    );

    // Initial load if data is already available
    if (!_isInitialized && eventAsync is AsyncData<EventDatum>) {
      _isInitialized = true;
      Future.delayed(Duration.zero, () {
        if (mounted) {
          _initializeForm(eventAsync.value);
        }
      });
    }

    return eventAsync.when(
      data: (event) => _buildPageContent(context, event),
      loading: () => const Scaffold(
        backgroundColor: AppColors.bgDark,
        body: Center(child: SpinLoaderWidget()),
      ),
      error: (e, s) => Scaffold(
        backgroundColor: AppColors.bgDark,
        body: Center(child: Text(e.toString())),
      ),
    );
  }

  Widget _buildPageContent(BuildContext context, EventDatum event) {
    // Keep controllers alive during initialization
    ref.watch(tEDCProvider(Strings.autoDeleteAfterHoursInput));
    ref.watch(tEDCProvider(Strings.numberOfPrintedPhotosInput));
    ref.watch(tEDCProvider(Strings.eventNameInput));

    return StatusbarWidget(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        // تفعيل رفع المحتوى عند ظهور الكيبورد
        resizeToAvoidBottomInset: true,
        bottomNavigationBar: _buildBottomActions(event),
        appBar: CustomAppBar(
          centerTitle: true,
          titleWidget: Text(
            AppTextConstant.editEvent,
            style: AppTextStyles.s14w400.copyWith(color: AppColors.white),
          ),
          showBack: true,
        ),
        body: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            // إخفاء الكيبورد بمجرد بدء السكرول اليدوي
            if (notification is ScrollStartNotification &&
                notification.dragDetails != null) {
              _unfocus();
            }
            return false;
          },
          child: GestureDetector(
            onTap: _unfocus,
            child: SingleChildScrollView(
              controller: _scrollController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPreviewSection(),
                    Gap(40.h),
                    buildBackgroundLogoSection(context, event),
                    Gap(30.h),
                    _buildSectionHeader(AppTextConstant.basicInfo),
                    Gap(20.h),
                    AppTextFormField(
                      stringKey: Strings.eventNameInput,
                      hintText: AppTextConstant.eventname,
                      labelText: AppTextConstant.eventname,
                      textInputAction: TextInputAction.next,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                      ]),
                    ),
                    Gap(16.h),
                    _buildDateTimeRow(key: _dateTimeKey),
                    Gap(20.h),
                    _buildSectionHeader(
                        AppTextConstant.guestExperiencePermissions),

                    Gap(30.h),

                    _buildSwitchItem(
                        AppTextConstant.createGuests,
                        allowGalleryUploadProvider,
                        'Allow guests to upload from gallery'),
                    Gap(16.h),
                    _buildSwitchItem(
                        AppTextConstant.createGuestsAlloW,
                        allowViewOthersMediaProvider,
                        'Allow guests to view others photos'),
                    Gap(16.h),
                    _buildSwitchItem(
                        AppTextConstant.createAllOwMsg,
                        allowShortMessageProvider,
                        'Allow short message per media'),
                    Gap(16.h),
                    _buildSwitchItem(
                        'Allow Short Video',
                        allowShortVideoProvider,
                        'Enable short video recording'),
                    Gap(30.h),
                    _buildSectionHeader(AppTextConstant.postCreationControls),
                    _buildSwitchItem(
                        AppTextConstant.createApproveAlpom,
                        requireHostApprovalProvider,
                        'Approve media before appears in album'),
                    Gap(16.h),
                    AppTextFormField(
                      key: _autoDeleteKey,
                      stringKey: Strings.autoDeleteAfterHoursInput,
                      hintText: 'e.g. 48',
                      labelText: AppTextConstant.creteAutoDel,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.numeric(),
                        FormBuilderValidators.max(8760),
                      ]),
                    ),
                    Gap(16.h),
                    _buildSwitchItem(
                        AppTextConstant.creteMakeEvent,
                        makeEventPublicAfterExpiryProvider,
                        'Make event public after expiry'),
                    Gap(16.h),
                    _buildSwitchItem(AppTextConstant.creteAllowPrintedAlbum,
                        allowPrintedAlbumProvider, 'Allow printed album'),
                    Gap(16.h),
                    Consumer(builder: (context, ref, _) {
                      final allowPrinted = ref.watch(allowPrintedAlbumProvider);
                      //final selectedId = event.pricePackageId;
                      final packagesAsync = ref.watch(pricePackagesProvider);

                      if (!allowPrinted) return const SizedBox.shrink();

                     /* final shotsLimit = packagesAsync.when(
                        data: (packages) {
                          final p = packages.firstWhere(
                              (p) => p.id == selectedId,
                              orElse: () => packages.first);
                          return p.shotsLimit ?? 1000;
                        },
                        loading: () => 1000,
                        error: (_, __) => 1000,
                      );*/
                      return Column(
                        children: [
                          Gap(16.h),
                          AppTextFormField(
                            key: _printedPhotosKey,
                            stringKey: Strings.numberOfPrintedPhotosInput,
                            hintText: 'e.g. 0',
                            labelText: AppTextConstant.numberPrented,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _unfocus(),
                            validator: FormBuilderValidators.compose([
                              FormBuilderValidators.numeric(),
                              FormBuilderValidators.max(1000),
                            ]),
                          ),
                        ],
                      );
                    }),
                    Gap(16.h),
                    _buildSwitchItem(AppTextConstant.creteRecivedGofts,
                        allowGiftsProvider, 'Allow guests to send gifts'),
                    Gap(50.h), // مساحة أمان للسكرول
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Widgets المقسمة لتحسين القراءة ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.s12w600.copyWith(color: AppColors.white8080),
      ),
    );
  }

  Widget _buildBottomActions(EventDatum event) {
    return Container(
      height: 80.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.bgDark,
        border: Border(
            top: BorderSide(color: AppColors.white.withValues(alpha: 0.05))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Consumer(builder: (_, ref, __) {
              final isLoading =
                  ref.watch(updateEventProvider.select((v) => v.isLoading));
              return CustomBottonWidget(
                height: 52.h,
                radios: 12.r,
                gradient: MyGradient.coloredGradient,
                loading: isLoading ||
                    ref.watch(
                        fileUploadProvider(Strings.uploadereventbackground)
                            .select(
                      (value) => value.isLoading,
                    )) ||
                    ref.watch(
                        fileUploadProvider(Strings.uploadereventlogo).select(
                      (value) => value.isLoading,
                    )),
                onPressed: () => _submitForm(event),
                child: Text(AppTextConstant.containee,
                    style:
                        AppTextStyles.s16w700.copyWith(color: AppColors.white)),
              );
            }),
          ),
        ],
      ),
    );
  }

  void _submitForm(EventDatum event) {
    _unfocus();

    // 1. Validate Date/Time
    final startDateTime = ref.read(startDateTimeProvider);
    final endDateTime = ref.read(endDateTimeProvider);
    if (startDateTime == null || endDateTime == null) {
      _scrollToError(_dateTimeKey);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select start and end date")),
      );
      return;
    }

    if (endDateTime.isBefore(startDateTime) ||
        endDateTime.isAtSameMomentAs(startDateTime)) {
      _scrollToError(_dateTimeKey);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Invalid input, End date must be after start date"),
        backgroundColor: Colors.red,
      ));
      return;
    }

    // 3. Validate Form Fields and Scroll to Error
    if (!formKey.currentState!.validate()) {
      if (_isInvalid(Strings.autoDeleteAfterHoursInput, [
        FormBuilderValidators.numeric(),
        FormBuilderValidators.max(8760),
      ])) {
        _scrollToError(_autoDeleteKey);
      } else if (ref.read(allowPrintedAlbumProvider)) {
       // final packages = ref.read(pricePackagesProvider).asData?.value;
        //final selectedId = event.pricePackageId;
       // final selectedPackage = packages?.firstWhere((p) => p.id == selectedId,
       //    orElse: () => packages.first);
     //   final shotsLimit = selectedPackage?.shotsLimit ?? 1000;
        if (_isInvalid(Strings.numberOfPrintedPhotosInput, [
          FormBuilderValidators.numeric(),
          FormBuilderValidators.max(1000),
        ])) {
          _scrollToError(_printedPhotosKey);
        }
      }
      return;
    }

    final params = CreateEventParamModel(
      backgroundImageUrl: ref
          .read(fileUploadProvider(
            Strings.uploadereventbackground,
          ))
          .data
          .firstOrNull
          ?.data
          ?.id,
      logoUrl: ref
          .read(fileUploadProvider(
            Strings.uploadereventlogo,
          ))
          .data
          .firstOrNull
          ?.data
          ?.id,
      eventName: getInput(ref, Strings.eventNameInput),
      startDateTime: startDateTime.toIso8601String(),
      endDateTime: endDateTime.toIso8601String(),
      themeId: event.themeId,
      cameraSkinId: event.cameraSkinId,
      filterPresetId: event.filterPresetId,
      allowGalleryUpload: ref.read(allowGalleryUploadProvider),
      allowViewOthersMedia: ref.read(allowViewOthersMediaProvider),
      allowShortMessage: ref.read(allowShortMessageProvider),
      allowShortVideo: ref.read(allowShortVideoProvider),
      shortVideoDuration: event.shortVideoDuration ?? 10,
      requireHostApproval: ref.read(requireHostApprovalProvider),
      location: event.location,
      autoDeleteAfterHours:
          int.tryParse(getInput(ref, Strings.autoDeleteAfterHoursInput)) ?? 48,
      makeEventPublicAfterExpiry: ref.read(makeEventPublicAfterExpiryProvider),
      allowPrintedAlbum: ref.read(allowPrintedAlbumProvider),
      numberOfPrintedPhotos:
          int.tryParse(getInput(ref, Strings.numberOfPrintedPhotosInput)) ?? 0,
      allowGifts: ref.read(allowGiftsProvider),
      status: '1',
    );
    ref
        .read(updateEventProvider.notifier)
        .updateEvent(eventId: event.id ?? '', params: params);
  }

  // يتم تضمين بقية الـ Widgets مثل _buildPreviewSection و _buildLogoSection بنفس المنطق السابق مع التأكد من استخدام .w و .h
  // ... (لأغراض الاختصار، بقية الـ Helper Widgets تتبع نفس النمط المنظم أعلاه)

  SizedBox buildBackgroundLogoSection(BuildContext context, EventDatum event) {
    return SizedBox(
      height: 184.h,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          _EventImageUploadWidget(event: event, isBackground: true),
          _EventImageUploadWidget(event: event, isBackground: false),
        ],
      ),
    );
  }

  Widget _buildPreviewSection() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: GestureDetector(
        onTap: () {
          context.push(AppRoutes.themeName);
        },
        child: SizedBox(
          width: double.infinity,
          height: 291.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(Assets.images.coloredbg.path,
                  width: double.infinity, fit: BoxFit.cover),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(Assets.images.phone.path,
                      width: 105.w, height: 200.h),
                  TextButton.icon(
                    onPressed: () {
                      context.push(AppRoutes.themeName);
                    },
                    icon: Icon(Icons.arrow_forward_ios,
                        color: AppColors.white, size: 12.sp),
                    label: Text(AppTextConstant.changeTheme,
                        style: AppTextStyles.s12w400
                            .copyWith(color: AppColors.white)),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateTimeRow({Key? key}) {
    return Row(
      key: key,
      children: [
        Expanded(child: _buildDateTimePicker(true)),
        Gap(10.w),
        Expanded(child: _buildDateTimePicker(false)),
      ],
    );
  }

  Widget _buildDateTimePicker(bool isStart) {
    final provider = isStart ? startDateTimeProvider : endDateTimeProvider;
    return Consumer(builder: (context, ref, _) {
      final value = ref.watch(provider);
      return GestureDetector(
        onTap: () async {
          _unfocus();
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(const Duration(days: 365)),
          );
          if (date != null) {
            final time = await showTimePicker(
                context: context, initialTime: TimeOfDay.now());
            if (time != null) {
              ref.read(provider.notifier).state = DateTime(
                  date.year, date.month, date.day, time.hour, time.minute);
            }
          }
        },
        child: Container(
          padding: EdgeInsets.all(12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  isStart
                      ? AppTextConstant.startDateTime
                      : AppTextConstant.endDateTime,
                  style:
                      AppTextStyles.s12w600.copyWith(color: AppColors.white)),
              Gap(5.h),
              Text(
                  value != null
                      ? "${value.day}/${value.month} ${value.hour}:${value.minute}"
                      : "Select",
                  style: AppTextStyles.s14w400.copyWith(
                      color:
                          value != null ? AppColors.white : AppColors.white50)),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildSwitchItem(String title, StateProvider<bool> provider,
      [String? subtitle]) {
    return Consumer(builder: (context, ref, _) {
      return Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        AppTextStyles.s14w400.copyWith(color: AppColors.white)),
                if (subtitle != null)
                  Text(subtitle,
                      style: AppTextStyles.s12w400
                          .copyWith(color: AppColors.white50)),
              ],
            ),
          ),
          CustomSwitcer(
            val: ref.watch(provider),
            onTap: () => ref.read(provider.notifier).update(
                  (state) => !ref.read(provider.notifier).state,
                ),
          ),
          /*
          Switch(
            value: ref.watch(provider),
            onChanged: (v) => ref.read(provider.notifier).state = v,
          ),*/
        ],
      );
    });
  }

  //========================================================
  final sliderBValueProvider = StateProvider<double>((ref) => 0);
}

class _EventImageUploadWidget extends StatelessWidget {
  final EventDatum event;
  final bool isBackground;

  const _EventImageUploadWidget({
    required this.event,
    required this.isBackground,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: isBackground ? 0 : null,
      left: isBackground ? 0 : 20.w,
      right: isBackground ? 0 : null,
      bottom: !isBackground ? 0 : null,
      child: BorderWidget(
        radios: 24.r,
        borderColor: AppColors.white.withValues(alpha: 0.12),
        width: isBackground ? double.infinity : 100.h,
        height: isBackground ? 132.h : 100.h,
        child: FileUploadWidget(
          id: isBackground
              ? Strings.uploadereventbackground
              : Strings.uploadereventlogo,
          child: SelectImageContainerWidget(
            height: isBackground ? 129.h : 97.h,
            id: isBackground
                ? Strings.uploadereventbackground
                : Strings.uploadereventlogo,
            child: SizedBox(
              height: isBackground ? 122.h : 90.h,
              width: double.infinity,
              child: Visibility(
                visible:
                    (isBackground ? event.backgroundImageUrl : event.logoUrl) ==
                        null,
                replacement: AppImage(
                  path: isBackground ? event.backgroundImageUrl : event.logoUrl,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.iconsNew.cameraIns.svg(
                      width: 32.h,
                      height: 32.h,
                      color: AppColors.white8080,
                    ),
                    Gap(10.h),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Text(
                            isBackground
                                ? AppTextConstant.backgroundImage
                                : AppTextConstant.addLogo,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.s12w400
                                .copyWith(color: AppColors.white8080),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
