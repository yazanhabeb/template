import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart'
    show AppTextFormField, getInput;
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/contact_us/presentation/providers/create_ticket_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/widgets/file_upload_widget.dart'
    hide Gap;
import 'package:app_name/feature/profile/view_profile/presentation/widgets/attachments_bottom_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

@immutable
class ContantSupportpage extends ConsumerStatefulWidget {
  const ContantSupportpage({super.key});

  @override
  ConsumerState<ContantSupportpage> createState() => _ContantSupportpageState();
}

class _ContantSupportpageState extends ConsumerState<ContantSupportpage> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // 1. مراقبة الحالة العامة للمزود في الأعلى (إدارة مركزية)
    final createTicketState = ref.watch(createTicketProvider);

    // 2. معالجة النتائج (النجاح والفشل) عبر Listeners
    ref.listen(createTicketProvider, (previous, next) {
      if (next.isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ticket sent successfully!')),
        );
        context.pop();
      }
    });

    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.contactsupport,
        ),
        backgroundColor: AppColors.bgDark,
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 3. تغليف الزر بـ Consumer لمراقبة حالة الـ isLoading بدقة
              Consumer(
                builder: (context, ref, child) {
                  return PrimaryButton(
                    // نستخدم الحالة التي تم تعريفها في الأعلى
                    isLoading: createTicketState.isLoading ||
                        ref.watch(
                            fileUploadProvider(Strings.uploadercontactusfiles)
                                .select((value) {
                          return value.isLoading;
                        })),
                    padding: EdgeInsets.zero,
                    decoration: MyBoxDecoration.b1.copyWith(
                      color: AppColors.primary,
                      border: Border.all(color: AppColors.primary, width: 0),
                    ),

                    text: AppTextConstant.send,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        ref.read(createTicketProvider.notifier).submit(
                              subject: getInput(ref, Strings.subjectinput),
                              message: getInput(ref, Strings.messageinput),
                            );
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTextConstant.needhelp,
                    style:
                        AppTextStyles.s24w600.copyWith(color: AppColors.white),
                  ),
                  Gap(4.h),
                  Text(
                    AppTextConstant.oursupportteamishere,
                    style: AppTextStyles.s14w400
                        .copyWith(color: AppColors.white50),
                  ),
                  Gap(24.h),

                  /// ----------- حقول الإدخال -----------
                  AppTextFormField(
                    stringKey: Strings.subjectinput,
                    hintText: AppTextConstant.brieflydescribeyourissue,
                    labelText: AppTextConstant.subject,
                    maxLines: 2,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),
                  Gap(20.h),
                  AppTextFormField(
                    stringKey: Strings.messageinput,
                    hintText: AppTextConstant.pleasedescribeissueindetail,
                    labelText: AppTextConstant.messages,
                    maxLines: 5,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),
                  Gap(20.h),

                  /// ----------- إدارة حالة رفع الصورة المرفقة -----------
                  FileUploadWidget(
                    id: Strings.uploadercontactusfiles,
                    child: SelectImageContainerWidget(
                      id: Strings.uploadercontactusfiles,
                      supportFiles: true,
                      isMulti: true,
                      height: 100,
                      child: const AttachmentsButton(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
