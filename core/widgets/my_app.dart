// ignore_for_file: unnecessary_overrides

import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:country_code_picker/country_code_picker.dart';

import 'package:app_name/route/app_router.dart';

import '../config/app_config.dart';
import '../mixins/keyboard_mixin.dart';
import '../providers/app_providers.dart';
import 'app_builder.dart';

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp>
    with WidgetsBindingObserver, KeyboardMixin {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(appLifecycleProvider.notifier).state = state;
  }

  @override
  Widget build(BuildContext context) {
    AdaptiveSize.init(context);
    return MaterialApp.router(
      theme: AppTextStyles().theme,
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      //  !AppConfig.isProduction,
      localizationsDelegates: [
        ...context.localizationDelegates,
        CountryLocalizations.delegate,
      ],
      routerConfig: appRouter,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
       builder: (context, child) =>
          AppBuilder(child: child) ,
    );
  }

  @override
  void onKeyboardHeightChanged(double height) {
    ref.read(keyboardHeightProvider.notifier).state = height;
  }
}
