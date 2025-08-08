import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_core.dart';
import 'core/config/env.dart';
import 'core/constants/app_assets.dart';
import 'core/helper/bloc_observer.dart';
import 'flavors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  F.appFlavor = Flavor.dev; // تعيين الفليفر
  await loadEnvFile('assets/env/.env_dev');
  await initializeAppCore(); // استدعاء التهيئة

  BlocOverrides.runZoned(
    () {
      runApp(EasyLocalization(
          path: AppAssets.appTranslations,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          fallbackLocale: const Locale('en'),
          startLocale: const Locale('ar'),
          child: const MyApp()));
    },
    blocObserver: MyBlocObserver(),
  );
}
