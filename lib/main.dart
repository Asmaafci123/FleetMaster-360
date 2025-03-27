import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/config/routes.dart';
import 'package:fms/presentation/screens/admin_login/admin_login_screen.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/loading/loading_screen.dart';
import 'package:fms/presentation/screens/login/login_screen.dart';
import 'package:fms/presentation/screens/maintenance/maintenance_screen.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/on_Road/bloc/trip-bloc.dart';
import 'package:fms/presentation/screens/precheck/precheck_screen.dart';
import 'package:fms/presentation/screens/precheck_tools/precheck_tools_screen.dart';
import 'package:fms/presentation/screens/splash/splash_screen.dart';
import 'package:fms/presentation/screens/splsh/splash-screen.dart';
import 'package:fms/presentation/screens/take5/dangers_screen.dart';
import 'package:fms/presentation/screens/take5/take5_step1.dart';
import 'package:fms/presentation/screens/take5/take5_step2.dart';
import 'package:fms/presentation/screens/terms_and_conditions/terms_and_conditions_screen.dart';
import 'package:fms/presentation/screens/time_line.dart';
import 'package:fms/presentation/screens/truck_login/truck_login_screen.dart';
import 'package:fms/presentation/screens/unloading/unloading_screen.dart';
import 'package:fms/presentation/screens/waiting_plant/waiting_plant_screen.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import 'core/constants/app_assets.dart';

import 'data/models/risk_model/risk_model.dart';
import 'injection_container.dart' as di;
import 'logic/on_road/on_road_cubit.dart';
import 'logic/truck_installations/truck_cubit.dart';
class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}
void main() async{
  HttpOverrides.global = MyHttpOverrides();
  await di.init();
  await Hive.initFlutter();
  await Hive.openBox<RiskModel>('All Risks');
  runApp(
      EasyLocalization(
      path: AppAssets.appTranslations,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('ar'),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return  MultiBlocProvider(
      providers: [
        BlocProvider<TripBloc>(
          create: (BuildContext context) => TripBloc(),
        ),
        BlocProvider<OnRoadCubit>(create: (context) => di.sl<OnRoadCubit>()),
      ],
      child: ScreenUtilInit(
        child: MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          debugShowCheckedModeBanner: false,
          title: 'FMS',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          onGenerateRoute: AppRoutes.onGenerateRoutes,
          initialRoute:TruckSelectionScreen.routeName,
        ),
      ),
    );
  }
}
