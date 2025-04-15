// import 'dart:async';
// import 'dart:io';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fms/core/config/routes.dart';
// import 'package:fms/core/thems/app_colors.dart';
// import 'package:fms/presentation/screens/on_Road/bloc/trip-bloc.dart';
// import 'package:fms/presentation/screens/splash/splash_screen.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_flutter/adapters.dart';
// import 'core/constants/app_assets.dart';
// import 'data/models/risk_model/risk_model.dart';
// import 'data/services/background/background_service.dart';
// import 'injection_container.dart' as di;
// import 'logic/on_road/on_road_cubit.dart';
// import 'package:flutter_background_service_android/flutter_background_service_android.dart';
// class MyHttpOverrides extends HttpOverrides{
//
//   @override
//   HttpClient createHttpClient(SecurityContext? context){
//     return super.createHttpClient(context)
//       ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
//   }
// }
//
// void main() async{
//   WidgetsFlutterBinding.ensureInitialized();
//   HttpOverrides.global = MyHttpOverrides();
//   await di.init();
//   await Hive.initFlutter();
//   await Hive.openBox<RiskModel>('All Risks');
//   await initializeService();
//   runApp(
//       EasyLocalization(
//       path: AppAssets.appTranslations,
//       supportedLocales: const [
//         Locale('en'),
//         Locale('ar'),
//       ],
//       fallbackLocale: const Locale('en'),
//       startLocale: const Locale('ar'),
//       child: const MyApp()));
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return  MultiBlocProvider(
//       providers: [
//         BlocProvider<TripBloc>(
//           create: (BuildContext context) => TripBloc(),
//         ),
//         BlocProvider<OnRoadCubit>(create: (context) => di.sl<OnRoadCubit>()),
//       ],
//       child: ScreenUtilInit(
//         child: MaterialApp(
//           localizationsDelegates: context.localizationDelegates,
//           supportedLocales: context.supportedLocales,
//           locale: context.locale,
//           debugShowCheckedModeBanner: false,
//           title: 'FMS',
//           theme: ThemeData(
//             colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
//             useMaterial3: true,
//           ),
//           onGenerateRoute: AppRoutes.onGenerateRoutes,
//           initialRoute:SplashScreen.routeName,
//         ),
//       ),
//     );
//   }
// }



import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fms/core/config/routes.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/data/models/user_model/user_model.dart';
import 'package:fms/presentation/screens/on_Road/bloc/trip-bloc.dart';
import 'package:fms/presentation/screens/splash/splash_screen.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/constants/app_api_end_points.dart';
import 'core/constants/app_assets.dart';
import 'data/data_sources/secure_storage.dart';
import 'data/models/responses/truck_installation_response/truck_installation_response.dart';
import 'data/models/risk_model/risk_model.dart';
import 'data/models/trip_model/trip_model.dart';
import 'data/services/location/location.dart';
import 'injection_container.dart' as di;
import 'logic/on_road/on_road_cubit.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}

Future<void> initializeService() async {
  final service = FlutterBackgroundService();

  /// OPTIONAL, using custom notification channel id
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'my_foreground', // id
    'MY FOREGROUND SERVICE', // title
    description:
    'This channel is used for important notifications.', // description
    importance: Importance.low, // importance must be at low or higher level
  );

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      // this will be executed when app is in foreground or background in separated isolate
      onStart: onStart,
      // auto start service
      autoStart: true,
      isForegroundMode: true,
      notificationChannelId: 'my_foreground',
      initialNotificationTitle: 'AWESOME SERVICE',
      initialNotificationContent: 'Initializing',
      foregroundServiceNotificationId: 888,
    ),
    iosConfiguration: IosConfiguration(
      // auto start service
      autoStart: false,
      // this will be executed when app is in foreground in separated isolate
      onForeground: onStart,
      // you have to enable background fetch capability on xcode project
      onBackground: onIosBackground,
    ),
  );

  // service.startService();
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling a background message ${message.messageId}');
}

// to ensure this is executed
// run app from xcode, then from xcode menu, select Simulate Background Fetch

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  SharedPreferences preferences = await SharedPreferences.getInstance();
  await preferences.reload();
  final log = preferences.getStringList('log') ?? <String>[];
  log.add(DateTime.now().toIso8601String());
  await preferences.setStringList('log', log);
  return true;
}


@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  HttpOverrides.global = MyHttpOverrides();
  DartPluginRegistrant.ensureInitialized();


  /// OPTIONAL when use custom notification
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });
    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }
  service.on('stopService').listen((event) {
    service.stopSelf();
  });
  final secureStorage = SecureStorageImpl();// 1. أنشئ التخزين
  TruckModel? currentTruck;
  final truckJson = await  secureStorage.readSecureData('installed truck');// 2. اقرأ البيانات
  if (truckJson != null) {
    final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
    currentTruck =TruckModel.fromJson(jsonMap);
  }

  service.on('startTrip').listen((data) {
    if(data!=null){
      currentTruck=TruckModel.fromJson(data["currentTruck"]);
    }
  });

  Timer.periodic(const Duration(seconds:20), (timer) async {
    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        double lat = double.maxFinite;
        double long= double.maxFinite;
        String responseMessage="";
        if (currentTruck!=null) {
          var loc = LocationService();
          Position p = await loc.getCurrentLocation();
          lat=p.latitude;
          long=p.longitude;
          http.Client client1=http.Client();
          try {
            final response = await client1.post(Uri.parse(AppEndpoints.getUserInfo),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization': 'Bearer ${AppConstants.accessToken}',
                },
                body: jsonEncode(
                  {
                    "userNumber": 14869,
                    "languageId": 2,
                  },
                ));
            if (response.statusCode == 200) {
              responseMessage="✅ Location sent successfully";
            } else {
              responseMessage="❌ Failed to send location: ${response.statusCode}";
            }
          } catch (e, stackTrace) {
            responseMessage = "❗ خطأ: $e";
          }
       }
        flutterLocalNotificationsPlugin.show(
          888,
          ' ${currentTruck?.truckNumber??""} موقع الشاحنة',
          " lat:$lat     long:$long           $responseMessage",
          // 'Awesome ${DateTime.now()}',
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'my_foreground',
              'MY FOREGROUND SERVICE',
              icon: 'ic_bg_service_small',
              ongoing: true,
            ),
          ),
        );

        // if you don't using custom notification, uncomment this
        // service.setForegroundNotificationInfo(
        //   title: "My App Service",
        //   content: "Updated at ${DateTime.now()}",
        // );
      }
    }
  });
}

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await Firebase.initializeApp();//why 2 times
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await di.init();
  await Hive.initFlutter();
  await Hive.openBox<RiskModel>('All Risks');
//  await initializeService();
 // initializeBackgroundService();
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
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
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
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
            useMaterial3: true,
          ),
          onGenerateRoute: AppRoutes.onGenerateRoutes,
          initialRoute: SplashScreen.routeName,
        ),
      ),
    );
  }
}
