import 'package:app_name/core/shared_widgets/other_widgets/grid_view.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart'; // مهم جداً
import 'package:app_name/core/widgets/InterestCard.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/presentation/providers/interests_provider.dart';
import 'package:app_name/feature/profile/select_intereted/presentation/providers/save_interests_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

class InterestsGrid extends ConsumerWidget {
  const InterestsGrid({super.key});

  static const double requiredAspectRatio = (171.5 / 265);
  static double requiredSpacing = 10.0.h;
  static const int crossAxisCount = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // مراقبة القائمة المختارة
    final selectedIds = ref.watch(selectedInterestIdsProvider);

    return ApplyProviderWidget(     
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: requiredAspectRatio,
        crossAxisSpacing: requiredSpacing,
        mainAxisSpacing: requiredSpacing,
      ),
      asyncValue: ref.watch(interestsProvider),
      itemBuilder: (context, index, model) {
        final interest = model as InterestItem;
        final isSelected = selectedIds.contains(interest.id);

        return InterestCard(
          onTap: () {
            // تحديث البروفايدر الخاص بالاختيارات
            final notifier = ref.read(selectedInterestIdsProvider.notifier);
            if (isSelected) {
              notifier.state = notifier.state.where((id) => id != interest.id).toList();
            } else {
              notifier.state = [...notifier.state, interest.id!];
            }
          },
          imagePath: interest.image ?? "",
          label: interest.name ?? "",
          isSelected: isSelected,
        );
      },
      getLoaderModel: () => const InterestItem(),
      retryCallback: () => ref.refresh(interestsProvider.future),
      onRefresh: () => ref.refresh(interestsProvider.future),
    );
  }
}