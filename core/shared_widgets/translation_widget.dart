 import 'package:app_name/core/models/generic_data.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final translationsProvider = StateProvider<dynamic>((ref) {
  return;
});

class TranslatorWidget extends StatelessWidget {
  const TranslatorWidget(this.itemBuilder, {super.key});
  final Widget Function(Translations translation) itemBuilder;
  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        var dataList = ref.watch(translationsProvider);
        return dataList.when(
          skipLoadingOnRefresh: false,
          skipLoadingOnReload: false,
          error: (error, stackTrace) => RetryWidget(
            onRetry: () {
              ref.invalidate(translationsProvider);
            },
          ),
          loading: () => const CustomLoaderWidget(),
          data: (translations) {
            return itemBuilder.call(translations);
          },
        );
      },
    );
  }
}
