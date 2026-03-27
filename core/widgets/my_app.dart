import 'package:app_name/core/providers/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:country_code_picker/country_code_picker.dart';

import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/route/app_router.dart';

import '../config/app_config.dart';
import '../providers/app_providers.dart';
import 'app_builder.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// 🔥 Router من provider
    final router = ref.watch(appRouterProvider);

    /// 🔥 locale من provider (مو من context)
    final locale = ref.watch(languageProvider);

    /// 🔥 lifecycle listener (بدون mixin)
    ref.listen<AppLifecycleState>(
      appLifecycleProvider,
      (_, state) {},
    );

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,

      /// 🎨 Theme
      theme: AppTextStyles().theme,

      /// 🌍 Localization
      locale: locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: [
        ...context.localizationDelegates,
        CountryLocalizations.delegate,
      ],

      /// 🚀 Router
      routerConfig: router,

      /// 🔧 Builder
      builder: (context, child) {
        return AppBuilder(child: child);
      },
    );
  }
}