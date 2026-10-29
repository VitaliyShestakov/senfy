import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'app/app_dependencies.dart';
import 'app/cashify_app.dart';
import 'core/app_language.dart';

void main() {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  final language = AppLanguage.fromSystemCode(
    PlatformDispatcher.instance.locale.languageCode,
  );
  runApp(
    CashifyApp(
      dependencies: AppDependencies.production(),
      initialLanguage: language,
      onReady: FlutterNativeSplash.remove,
    ),
  );
}
