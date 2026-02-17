import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

// -----------------------------------------------------------------------------
//  (SectionHeader) -
// -----------------------------------------------------------------------------

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 24.w, top: 24.0.h, bottom: 8.0.h),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.s14w600.copyWith(
          color: AppColors.white70,
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
//
// -----------------------------------------------------------------------------

class ProfileSectionWidget extends StatelessWidget {
  final String sectionTitle;

  //   Widgets
  final List<Widget> items;

  const ProfileSectionWidget({
    Key? key,
    required this.sectionTitle,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // .
        SectionHeader(title: sectionTitle),
        Gap(10.h),

        ..._buildItemsWithSpacing(context),
      ],
    );
  }

  List<Widget> _buildItemsWithSpacing(BuildContext context) {
    List<Widget> widgets = [];
    for (int i = 0; i < items.length; i++) {
      widgets.add(items[i]);

      if (i < items.length - 1) {
        widgets.add(SizedBox(height: 10.h));
      }
    }
    return widgets;
  }
}
