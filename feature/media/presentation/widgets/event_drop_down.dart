import 'package:app_name/core/shared_widgets/drop_down/custom_dropdown.dart';
import 'package:app_name/feature/events/events/presention/providers/event_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EventDropdown extends ConsumerWidget {
  final String labelText;
  final String hintText;

  const EventDropdown({
    super.key,
    required this.labelText,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(eventsProvider);

    return eventsAsync.maybeWhen(
      data: (data) {
        final dropDownItems = data.items
            .where((e) => e.eventName != null && e.id != null)
            .map((e) => DropDownModel(name: e.eventName!, id: e.id!))
            .toList();
        return CustomDropDown(
          dropDownItems,
          stringKey: "media_event_filter",
          title: labelText,
          hint: hintText,
        );
      },
      orElse: () => CustomDropDown(
        [],
        stringKey: "media_event_filter",
        title: labelText,
        hint: hintText,
      ),
    );
  }
}
