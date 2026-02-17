import 'package:app_name/core/helper/media/image_picker.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/phone/mobile_phone_text_field.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart'
    show tEDCProvider, AppTextFormField, getInput;
import 'package:app_name/core/widgets/avatar_widget.dart';
import 'package:app_name/core/widgets/bottom_with_arrow.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/update_profile_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/user_storage_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/widgets/file_upload_widget.dart' hide Gap;
import 'package:app_name/feature/profile/view_profile/presentation/widgets/bottom_sheet_widget.dart';
import 'package:app_name/feature/profile/view_profile/presentation/widgets/profile_section_widget.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/core/data_state_model.dart';

import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

@immutable
class EditProfile extends ConsumerWidget {
  EditProfile({super.key});
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listenManual(userStorageProvider, (previous, userData) {
      Future(
        () {
          if (userData?.name != null) {
            ref.read(tEDCProvider(Strings.profilefieldinputname)).text =
                userData!.name!;
          }
        },
      );
    }, fireImmediately: true);

    

    ref.listen<DataStateModel<AuthResponseModel>>(updateProfileProvider,
        (previous, next) {
      if (next.isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Profile updated successfully!')),
        );
        context.pop();
      }
    });

    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.profile,
          actions: [],
        ),
        backgroundColor: AppColors.bgDark,
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Consumer(
                builder: (_, WidgetRef ref, __) {
                  return PrimaryButton(
                    isLoading: ref.watch(
                      updateProfileProvider.select((value) => value.isLoading),
                    ),
                    padding: EdgeInsets.zero,
                    decoration: MyBoxDecoration.b1.copyWith(
                        border: Border.all(
                      color: AppColors.primary,
                      width: 0,
                    )),
                    text: AppTextConstant.containee,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        ref.read(updateProfileProvider.notifier).submit(
                              name:
                                  getInput(ref, Strings.profilefieldinputname),
                            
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
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10.h),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Consumer(
                            builder: (_, WidgetRef ref, __) {
                              var avatar = ref.watch(userStorageProvider.select(
                                (value) => value?.icon,
                              ));

                              return FileUploadWidget(
                                  id: Strings.uploaderavatar,
                                  child: AvatarWidget(
                                    url: avatar,
                                  ));
                            },
                          )
                        ]),
                  ),

                  /// ----------- name Field -----------
                  AppTextFormField(
                    obscureText: false,
                    labelText: AppTextConstant.name,
                    stringKey: Strings.profilefieldinputname,
                    hintText: AppTextConstant.name,
                    keyboardType: TextInputType.name,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),

                  Gap(40.h),

                  /// --------- change phone number Field ---------
                  ProfileSectionWidget(
                    sectionTitle: AppTextConstant.more,
                    items: [
                      BottomWithArrow(
                        onTap: () {
                          showmodelsheet(
                            context: context,
                            sheetTitle: AppTextConstant.changephonenumber,
                            titlebottom: AppTextConstant.Sendcode,
                            contentWidget: MobilePhoneTextField(
                              readOnly: false,
                              labelText: AppTextConstant.phonenumber,
                              fillColor: AppColors.bgbottom,
                            ),
                          );
                        },
                        icon: Assets.icons.phoneChIcon.svg(),
                        title: AppTextConstant.changephonenumber,
                      ),
                    ],
                  ),
                  Gap(10.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
