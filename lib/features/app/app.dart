import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playground_booking_app/app_state.dart';
import 'package:playground_booking_app/features/app/material_app.dart';
import 'package:playground_booking_app/global/localization/supported_locales.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key, required this.appState});
  final FFAppState appState;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => appState,
      child: EasyLocalization(
        supportedLocales: SupportedLocales.locales,
        path: SupportedLocales.path,
        fallbackLocale: SupportedLocales.arabic,
        startLocale: SupportedLocales.arabic,
        child: const AppMaterialApp(),
      ),
    );
  }
}
