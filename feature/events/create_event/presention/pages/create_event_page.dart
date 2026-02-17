// ignore_for_file: deprecated_member_use_from_same_package

import 'package:app_name/core/helper/media/image_picker.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/a_dialogs/succes_event_dialog.dart';
import 'package:app_name/feature/events/create_event/presention/widgets/item_ctreate_event_widget.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/widgets/file_upload_widget.dart'
    hide Gap;
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
import 'package:app_name/feature/events/create_event/presention/providers/create_event_provider.dart';
import 'package:app_name/feature/events/create_event/presention/providers/price_packages_provider.dart';
import 'package:app_name/feature/events/create_event/presention/providers/create_event_form_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/nav/presentation/pages/nav_page.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:go_router/go_router.dart';

class CreateEventPage extends ConsumerStatefulWidget {
  final String eventName;
  const CreateEventPage(this.eventName, {super.key});

  @override
  ConsumerState<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends ConsumerState<CreateEventPage> {
  final formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();

  // Keys for scrolling to errors
  final GlobalKey _dateTimeKey = GlobalKey();
  final GlobalKey _packageKey = GlobalKey();
  final GlobalKey _autoDeleteKey = GlobalKey();
  final GlobalKey _printedPhotosKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Reset all form data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(startDateTimeProvider);
      ref.invalidate(endDateTimeProvider);
      ref.invalidate(selectedPackageIdProvider);
      ref.invalidate(allowGalleryUploadProvider);
      ref.invalidate(allowViewOthersMediaProvider);
      ref.invalidate(allowShortMessageProvider);
      ref.invalidate(allowShortVideoProvider);
      ref.invalidate(requireHostApprovalProvider);
      ref.invalidate(makeEventPublicAfterExpiryProvider);
      ref.invalidate(allowPrintedAlbumProvider);
      ref.invalidate(allowGiftsProvider);

      // Reset text fields managed by tEDCProvider
      ref.read(tEDCProvider(Strings.autoDeleteAfterHoursInput)).clear();
      ref.read(tEDCProvider(Strings.numberOfPrintedPhotosInput)).clear();

      // Reset file upload states
      ref.invalidate(fileUploadProvider(Strings.uploadereventbackground));
      ref.invalidate(fileUploadProvider(Strings.uploadereventlogo));
    });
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
    // الاستماع لنجاح عملية إنشاء الحدث
    ref.listen<DataStateModel<String>>(createEventProvider,
        (previous, next) async {
      if (next.isSuccess) {
        ref.read(pageIndexProvider.notifier).state = 1;

        final result = await context.push(AppRoutes.webview, extra: {
          "url": next.data,
          "title": "",
        });
        if (result == true) {
          // ignore: unused_result, use_build_context_synchronously
          myShowModelBottomSheet(context,
              child: SuccesEventDialog(
                onTap1: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                onTap2: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
              ));
        }
      }
    });

    return StatusbarWidget(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        // تفعيل رفع المحتوى عند ظهور الكيبورد
        resizeToAvoidBottomInset: true,
        bottomNavigationBar: _buildBottomActions(),
        appBar: CustomAppBar(
          centerTitle: true,
          titleWidget: Text(
            AppTextConstant.createEvent,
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
              // سلوك احترافي لإخفاء الكيبورد عند السحب
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPreviewSection(),
                    Gap(40.h),
                    buildBackgroundLogoSection(context),
                    Gap(30.h),
                    _buildSectionHeader(AppTextConstant.basicInfo),
                    Gap(20.h),
                    _buildDateTimeRow(key: _dateTimeKey),
                    Gap(20.h),
                    _buildSectionHeader(
                        AppTextConstant.guestExperiencePermissions),
                    Gap(10.h),
                    CustomContainerWidget(
                        key: _packageKey,
                        borderRaduis: 12.r,
                        padding: EdgeInsets.all(16.w),
                        colorBorder: AppColors.white.withValues(alpha: 0.1),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppTextConstant.sizeParty,
                              style: AppTextStyles.s12w600
                                  .copyWith(color: AppColors.white),
                            ),
                            Gap(10.h),
                            _buildPricePackageDropdown(ref),
                            Gap(10.h),
                          ],
                        )),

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
                    Consumer(builder: (context, ref, _) {
                      final allowPrinted = ref.watch(allowPrintedAlbumProvider);
                      final selectedId = ref.watch(selectedPackageIdProvider);
                      final packagesAsync = ref.watch(pricePackagesProvider);

                      if (!allowPrinted) return const SizedBox.shrink();

                      final shotsLimit = packagesAsync.when(
                        data: (packages) {
                          final p = packages.firstWhere(
                              (p) => p.id == selectedId,
                              orElse: () => packages.first);
                          return p.shotsLimit ?? 1000;
                        },
                        loading: () => 1000,
                        error: (_, __) => 1000,
                      );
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
                              FormBuilderValidators.max(shotsLimit),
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

  Widget _buildBottomActions() {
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
            child: CustomBottonWidget(
              height: 52.h,
              radios: 12.r,
              onPressed: () {},
              colorbutton: AppColors.white.withValues(alpha: 0.08),
              child: Text(AppTextConstant.previewInvitation,
                  style:
                      AppTextStyles.s16w400.copyWith(color: AppColors.white)),
            ),
          ),
          Gap(10.w),
          Expanded(
            child: Consumer(builder: (_, ref, __) {
              final isLoading =
                  ref.watch(createEventProvider.select((v) => v.isLoading));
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
                onPressed: _submitForm,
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

  void _submitForm() {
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

    // 2. Validate Package
    final selectedPackageId = ref.read(selectedPackageIdProvider);
    if (selectedPackageId == null) {
      _scrollToError(_packageKey);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a package")),
      );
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
        final packages = ref.read(pricePackagesProvider).asData?.value;
        final selectedId = ref.read(selectedPackageIdProvider);
        final selectedPackage = packages?.firstWhere((p) => p.id == selectedId,
            orElse: () => packages.first);
        final shotsLimit = selectedPackage?.shotsLimit ?? 1000;
        if (_isInvalid(Strings.numberOfPrintedPhotosInput, [
          FormBuilderValidators.numeric(),
          FormBuilderValidators.max(shotsLimit),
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
      pricePackageId: selectedPackageId,
      eventName: widget.eventName,
      startDateTime: startDateTime.toIso8601String(),
      endDateTime: endDateTime.toIso8601String(),
      allowGalleryUpload: ref.read(allowGalleryUploadProvider),
      allowViewOthersMedia: ref.read(allowViewOthersMediaProvider),
      allowShortMessage: ref.read(allowShortMessageProvider),
      allowShortVideo: ref.read(allowShortVideoProvider),
      shortVideoDuration: 10,
      requireHostApproval: ref.read(requireHostApprovalProvider),
      autoDeleteAfterHours:
          int.tryParse(getInput(ref, Strings.autoDeleteAfterHoursInput)) ?? 48,
      makeEventPublicAfterExpiry: ref.read(makeEventPublicAfterExpiryProvider),
      allowPrintedAlbum: ref.read(allowPrintedAlbumProvider),
      numberOfPrintedPhotos: ref.read(allowPrintedAlbumProvider)
          ? (int.tryParse(getInput(ref, Strings.numberOfPrintedPhotosInput)) ??
              0)
          : null,
      allowGifts: ref.read(allowGiftsProvider),
      status: '1',
    );
    ref.read(createEventProvider.notifier).createEvent(params: params);
  }

  // يتم تضمين بقية الـ Widgets مثل _buildPreviewSection و _buildLogoSection بنفس المنطق السابق مع التأكد من استخدام .w و .h
  // ... (لأغراض الاختصار، بقية الـ Helper Widgets تتبع نفس النمط المنظم أعلاه)

  SizedBox buildBackgroundLogoSection(BuildContext context) {
    return SizedBox(
      height: 184.h,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          ...List.generate(
            2,
            (index) => Positioned(
              top: index == 0 ? 0 : null,
              left: index == 0 ? 0 : 20.w,
              right: index == 0 ? 0 : null,
              bottom: index != 0 ? 0 : null,
              child: BorderWidget(
                radios: 24.r,
                borderColor: AppColors.white.withValues(alpha: 0.12),
                width: index == 0 ? double.infinity : 100.h,
                height: index == 0 ? 132.h : 100.h,
                child: FileUploadWidget(
                  id: index == 0
                      ? Strings.uploadereventbackground
                      : Strings.uploadereventlogo,
                  child: SelectImageContainerWidget(
                    height: index == 0 ? 129.h : 97.h,
                    id: index == 0
                        ? Strings.uploadereventbackground
                        : Strings.uploadereventlogo,
                    child: SizedBox(
                      height: index == 0 ? 122.h : 90.h,
                      width: double.infinity,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Assets.iconsNew.cameraIns.svg(
                              width: 32.h,
                              height: 32.h,
                              color: AppColors.white8080),
                          Gap(10.h),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Text(
                                  index == 0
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
          )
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

  // دالة الـ Package Dropdown (تم اختصارها هنا لغرض الكود الكامل)
  Widget _buildPricePackageDropdown(WidgetRef ref) {
    return ref.watch(pricePackagesProvider).when(
          data: (packages) {
            if (ref.read(selectedPackageIdProvider) == null) {
              Future(
                () {
                  ref.read(selectedPackageIdProvider.notifier).state =
                      packages.first.id;
                },
              );
            }
            final selectedId = ref.watch(selectedPackageIdProvider);
            final currentIndex = packages.indexWhere((p) => p.id == selectedId);
            final activeIndex = currentIndex < 0 ? 0 : currentIndex;

            var selectedPackage = packages[activeIndex];
            return Column(
              children: [
                _buildPackageSlider(ref, packages, activeIndex),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0),
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selectedPackage.name,
                        style: AppTextStyles.s14w600
                            .copyWith(color: AppColors.white),
                      ),
                      Gap(12.h),
                      Row(
                        children: <Widget>[
                          Assets.iconsNew.person2
                              .svg(width: 16.w, height: 16.w),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                                '${AppTextConstant.upTo} ${selectedPackage.guestLimit ?? 0} ${AppTextConstant.guests}',
                                style: AppTextStyles.s12w400
                                    .copyWith(color: AppColors.white)),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('\$${selectedPackage.price ?? '0'}',
                                  style: AppTextStyles.s12w400
                                      .copyWith(color: AppColors.white)),
                              SizedBox(height: 4.h),
                              Text('Shots: ${selectedPackage.shotsLimit ?? 0}',
                                  style: AppTextStyles.s12w400
                                      .copyWith(color: AppColors.white70)),
                            ],
                          ),
                        ],
                      ),
                      /*   
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Guest Limit',
                                style: AppTextStyles.s12w400
                                    .copyWith(color: AppColors.white50),
                              ),
                              Gap(4.h),
                              Text(
                                '${selectedPackage.guestLimit ?? 0} guests',
                                style: AppTextStyles.s14w600
                                    .copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Shots Limit',
                                style: AppTextStyles.s12w400
                                    .copyWith(color: AppColors.white50),
                              ),
                              Gap(4.h),
                              Text(
                                '${selectedPackage.shotsLimit ?? 0} shots',
                                style: AppTextStyles.s14w600
                                    .copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Price',
                                style: AppTextStyles.s12w400
                                    .copyWith(color: AppColors.white50),
                              ),
                              Gap(4.h),
                              Text(
                                '\$${selectedPackage.price ?? '0'}',
                                style: AppTextStyles.s14w600
                                    .copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                        ],
                      ),*/
                    ],
                  ),
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text("Error: $e"),
        );
  }

  //========================================================
  final sliderBValueProvider = StateProvider<double>((ref) => 0);

  Widget _buildPackageSlider(
      WidgetRef ref, List<PricePackage> packages, int currentIndex) {
    double currentValSlider = ref.watch(sliderBValueProvider);
    final sliderTheme = SliderThemeData(
      trackHeight: 6.h,
      thumbShape: const RoundSliderThumbShape(
        enabledThumbRadius: 10.0,
      ),
      activeTickMarkColor: AppColors.white,
      padding: EdgeInsets.zero,
      // Set to transparent so the ShaderMask can handle the color
      activeTrackColor: Colors.transparent,
      inactiveTrackColor: Colors.white12, // Color for the unselected track
      thumbColor: Colors.white, // Color for the thumb circle
      overlayColor: Colors.white12,
      showValueIndicator: ShowValueIndicator.never,
    );
    // Custom gradient for the active part of the track
    const LinearGradient trackGradient = LinearGradient(
      colors: [
        Color(0xFF6B47FF), // Purple start
        Color(0xFF47E3FF), // Blue end
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
    return SliderTheme(
      data: sliderTheme,
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          final double activeWidth = bounds.width *
              ((currentValSlider - 0) / ((packages.length - 1).toDouble() - 0));

          final Rect activeRect =
              Rect.fromLTWH(0, 0, activeWidth, bounds.height);

          return trackGradient.createShader(activeRect);
        },
        blendMode: BlendMode.srcATop,
        child: Slider(
          thumbColor: AppColors.white,
          activeColor: Colors.white,
          value: currentIndex.toDouble(),
          min: 0,
          max: (packages.length - 1).toDouble(),
          divisions: (packages.length - 1) > 0 ? packages.length - 1 : 1,
          onChanged: (v) {
            ref.read(selectedPackageIdProvider.notifier).state =
                packages[v.toInt()].id;
            ref.read(sliderBValueProvider.notifier).state = v;
          },
        ),
      ),
    );
  }
}
