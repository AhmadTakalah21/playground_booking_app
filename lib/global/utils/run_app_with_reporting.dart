import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:playground_booking_app/features/app/app.dart';
import 'package:playground_booking_app/flutter_flow/flutter_flow_theme.dart';
import 'package:playground_booking_app/flutter_flow/flutter_flow_util.dart';
import 'package:playground_booking_app/global/blocs/app_bloc_observer.dart';

Future<void> runAppWithReporting() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      EasyLocalization.ensureInitialized();
      GoRouter.optionURLReflectsImperativeAPIs = true;
      usePathUrlStrategy();
      await FlutterFlowTheme.initialize();

      final appState = FFAppState();
      await appState.initializePersistedState();

      final app = App(appState: appState);
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

      Bloc.observer = AppBlocObserver();
      runApp(app);
    },
    (error, stackTrace) {
      debugPrint('runAppWithReporting error: $error');
      debugPrint('runAppWithReporting stackTrace: $stackTrace');
    },
  );
}
